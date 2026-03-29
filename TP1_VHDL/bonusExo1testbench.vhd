library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity bonusExo1testbench is
end bonusExo1testbench;

architecture bonusExo1testbench_Arch of bonusExo1testbench is

    component bonusExo1 is
        generic (
            N : integer
        );
        port (
            A      : in  std_logic_vector(N-1 downto 0);
            B      : in  std_logic_vector(N-1 downto 0);
            C      : in  std_logic_vector(N-1 downto 0);
            D      : in  std_logic_vector(N-1 downto 0);
            Pab    : out std_logic_vector(2*N-1 downto 0);
            Pcd    : out std_logic_vector(2*N-1 downto 0);
            S      : out std_logic_vector(2*N downto 0);
            ovf_ab : out std_logic;
            ovf_cd : out std_logic
        );
    end component;

    constant N : integer := 4;

    signal A_sim, B_sim, C_sim, D_sim : std_logic_vector(N-1 downto 0) := (others => '0');
    signal Pab_sim, Pcd_sim           : std_logic_vector(2*N-1 downto 0) := (others => '0');
    signal S_sim                      : std_logic_vector(2*N downto 0) := (others => '0');
    signal ovf_ab_sim, ovf_cd_sim     : std_logic := '0';

    -- Signaux de référence pour vérification
    signal Pab_calc, Pcd_calc         : unsigned(2*N-1 downto 0) := (others => '0');
    signal S_calc                     : unsigned(2*N downto 0) := (others => '0');
    signal ovf_ab_calc, ovf_cd_calc   : std_logic := '0';

begin

    MyComponentbonusExo1underTest : bonusExo1
        generic map ( N => N )
        port map (
            A      => A_sim,
            B      => B_sim,
            C      => C_sim,
            D      => D_sim,
            Pab    => Pab_sim,
            Pcd    => Pcd_sim,
            S      => S_sim,
            ovf_ab => ovf_ab_sim,
            ovf_cd => ovf_cd_sim
        );

    -- Calcul théorique de référence
    Pab_calc    <= unsigned(A_sim) * unsigned(B_sim);
    Pcd_calc    <= unsigned(C_sim) * unsigned(D_sim);
    S_calc      <= ('0' & Pab_calc) + ('0' & Pcd_calc);
    ovf_ab_calc <= '0' when Pab_calc(2*N-1 downto N) = to_unsigned(0, N) else '1';
    ovf_cd_calc <= '0' when Pcd_calc(2*N-1 downto N) = to_unsigned(0, N) else '1';

    -- Process de simulation
    MyStimulus_Proc : process
    begin

        for i in 0 to (2**N)-1 loop
            for j in 0 to (2**N)-1 loop

                A_sim <= std_logic_vector(to_unsigned(i, N));
                B_sim <= std_logic_vector(to_unsigned(j, N));
                C_sim <= std_logic_vector(to_unsigned((i+3) mod 2**N, N));
                D_sim <= std_logic_vector(to_unsigned((j+5) mod 2**N, N));

                wait for 100 us;

                report "A=" & integer'image(i) &
                       " | B=" & integer'image(j) &
                       " | C=" & integer'image((i+3) mod 2**N) &
                       " | D=" & integer'image((j+5) mod 2**N) &
                       " || Pab=" & integer'image(to_integer(unsigned(Pab_sim))) &
                       " | Pcd=" & integer'image(to_integer(unsigned(Pcd_sim))) &
                       " | S=" & integer'image(to_integer(unsigned(S_sim))) &
                       " | ovf_ab=" & std_logic'image(ovf_ab_sim) &
                       " | ovf_cd=" & std_logic'image(ovf_cd_sim);

                assert (unsigned(Pab_sim) = Pab_calc) or (unsigned(Pcd_sim) = Pcd_calc)or (unsigned(S_sim) = S_calc)or (ovf_ab_sim = ovf_ab_calc) or (ovf_cd_sim = ovf_cd_calc)
                    report "Failure ! " severity failure;
            end loop;
        end loop;

        report "Test ok (no assert...)";
        wait;

    end process;

end bonusExo1testbench_Arch;