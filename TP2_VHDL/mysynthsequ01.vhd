library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_unsigned.all;

entity synthsequ01 is
    generic ( N : integer := 2 );
    port (
        clock  : in  std_logic;
        reset  : in  std_logic;
        s1     : out std_logic_vector(2*N-1 downto 0)
    );
end synthsequ01;

architecture synthsequ01_Arch of synthsequ01 is

    -- Déclaration du composant compteur/décompteur
    component comptdecompNbits is
        generic ( N : integer );
        port (
            reset : in  std_logic;
            cpt   : in  std_logic;
            clock : in  std_logic;
            s1    : out std_logic_vector(N-1 downto 0)
        );
    end component;

    -- Déclaration du composant synthcomb01
    component synthcomb01 is
        generic ( N : integer );
        port (
            e1   : in  std_logic_vector(N-1 downto 0);
            e2   : in  std_logic_vector(N-1 downto 0);
            c_in : in  std_logic;
            sel  : in  std_logic;
            s1   : out std_logic_vector(2*N-1 downto 0)
        );
    end component;

    -- Déclaration du composant buffer à N bits
    component bufferNbits is
        generic ( N : integer );
        port (
            e1     : in  std_logic_vector(N-1 downto 0);
            reset  : in  std_logic;
            preset : in  std_logic;
            clock  : in  std_logic;
            s1     : out std_logic_vector(N-1 downto 0)
        );
    end component;

    -- Signaux internes

    -- Sortie du compteur (2N bits)
    signal cpt_s1     : std_logic_vector(2*N-1 downto 0);

    -- Entrées synthcomb01 extraites de la sortie du compteur
    signal comb_e1    : std_logic_vector(N-1 downto 0);  -- bits N-1 à 0
    signal comb_e2    : std_logic_vector(N-1 downto 0);  -- bits 2N-1 à N

    -- Sortie de synthcomb01
    signal comb_s1    : std_logic_vector(2*N-1 downto 0);

    -- Signal cpt piloté par l'automate
    signal cpt_sig    : std_logic;

    -- Automate de test
    type t_SM is (S0_INITCPT, S1_CPT, S2_INITDCPT, S3_DCPT, S4_END);
    signal r_SM       : t_SM := S0_INITCPT;
    signal reset_cpt  : std_logic;

begin

    -- Extraction des entrées pour synthcomb01 depuis la sortie du compteur
    comb_e1 <= cpt_s1(N-1 downto 0);
    comb_e2 <= cpt_s1(2*N-1 downto N);

    -- Sorties de l'automate vers le compteur
    reset_cpt <= '1' when r_SM = S0_INITCPT or r_SM = S2_INITDCPT or r_SM = S4_END else '0';
    cpt_sig   <= '1' when r_SM = S0_INITCPT or r_SM = S1_CPT      or r_SM = S4_END else '0';

    -- Process automate de test sur front descendant
    myAutomateProc : process (reset, clock)
    begin
        if reset = '1' then
            r_SM <= S0_INITCPT;
        elsif falling_edge(clock) then
            case r_SM is
                when S0_INITCPT =>
                    r_SM <= S1_CPT;
                when S1_CPT =>
                    if (cpt_s1 = (2**N)-1) then
                        r_SM <= S2_INITDCPT;
                    else
                        r_SM <= S1_CPT;
                    end if;
                when S2_INITDCPT =>
                    r_SM <= S3_DCPT;
                when S3_DCPT =>
                    if (cpt_s1 = 0) then
                        r_SM <= S4_END;
                    else
                        r_SM <= S3_DCPT;
                    end if;
                when S4_END =>
                    r_SM <= S4_END;
                when others =>
                    r_SM <= S0_INITCPT;
            end case;
        end if;
    end process;

    -- Instanciation du compteur/décompteur (sortie sur 2N bits)
    MyCompteur : comptdecompNbits
        generic map ( N => 2*N )
        port map (
            reset => reset_cpt,
            cpt   => cpt_sig,
            clock => clock,
            s1    => cpt_s1
        );

    -- Instanciation de synthcomb01
    MySynthComb : synthcomb01
        generic map ( N => N )
        port map (
            e1   => comb_e1,
            e2   => comb_e2,
            c_in => '1',
            sel  => '1',
            s1   => comb_s1
        );

    -- Instanciation du buffer (2N bits)
    MyBuffer : bufferNbits
        generic map ( N => 2*N )
        port map (
            e1     => comb_s1,
            reset  => reset,
            preset => '0',
            clock  => clock,
            s1     => s1
        );

end synthsequ01_Arch;
