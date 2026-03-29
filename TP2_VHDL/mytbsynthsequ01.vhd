library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_unsigned.all;

entity mytbsynthsequ01 is
end mytbsynthsequ01;

architecture mytbsynthsequ01_Arch of mytbsynthsequ01 is

    -- Déclaration du composant à tester
    component synthsequ01 is
        generic ( N : integer );
        port (
            clock  : in  std_logic;
            reset  : in  std_logic;
            s1     : out std_logic_vector(2*N-1 downto 0)
        );
    end component;

    -- Constantes
    constant N      : integer := 2;
    constant PERIOD : time    := 100 us;

    -- Signaux de simulation
    signal clock_sim : std_logic := '0';
    signal reset_sim : std_logic := '0';
    signal s1_sim    : std_logic_vector(2*N-1 downto 0) := (others => '0');

begin

    -- Instanciation du composant à tester
    MyComponentUnderTest : synthsequ01
        generic map ( N => N )
        port map (
            clock => clock_sim,
            reset => reset_sim,
            s1    => s1_sim
        );

    -- Génération de l'horloge
    My_clock_Proc : process
    begin
        clock_sim <= '0';
        wait for PERIOD/2;
        clock_sim <= '1';
        wait for PERIOD/2;

        if now = 100*PERIOD then
            wait;
        end if;
    end process;

    -- Stimulus : reset initial puis laisser tourner
    MyStimulus : process
    begin
        reset_sim <= '1';
        wait for PERIOD;
        reset_sim <= '0';
        wait;
    end process;

end mytbsynthsequ01_Arch;
