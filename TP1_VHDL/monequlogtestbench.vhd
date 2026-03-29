library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity monequlogtestbench is
end monequlogtestbench;

architecture monequlogtestbench_Arch of monequlogtestbench is

    component monequlog is
        port (
            A : in  std_logic;
            B : in  std_logic;
            C : in  std_logic;
            D : in  std_logic;
            E : in  std_logic;
            Y : out std_logic
        );
    end component;

    signal A_sim, B_sim, C_sim, D_sim, E_sim : std_logic := '0';
    signal Y_sim  : std_logic := '0';
    signal Y_calc : std_logic := '0';

    -- Signaux intermédiaires pour visualisation et vérification
    signal sig1 : std_logic := '0'; -- A or B
    signal sig2 : std_logic := '0'; -- not D
    signal sig3 : std_logic := '0'; -- C or (not D)
    signal sig4 : std_logic := '0'; -- (A or B) and (C or not D)

begin

    MyComponentmonequlogunderTest : monequlog
        port map (
            A => A_sim,
            B => B_sim,
            C => C_sim,
            D => D_sim,
            E => E_sim,
            Y => Y_sim
        );

    -- Calcul des signaux intermédiaires (miroir de ce qui est dans le design)
    sig1   <= A_sim or B_sim;
    sig2   <= not D_sim;
    sig3   <= C_sim or sig2;
    sig4   <= sig1 and sig3;
    Y_calc <= sig4 xor E_sim;

    MyStimulus_Proc : process
    begin

        for i in 0 to 31 loop

            A_sim <= to_unsigned(i, 5)(4);
            B_sim <= to_unsigned(i, 5)(3);
            C_sim <= to_unsigned(i, 5)(2);
            D_sim <= to_unsigned(i, 5)(1);
            E_sim <= to_unsigned(i, 5)(0);

            wait for 100 us;

            report "A=" & std_logic'image(A_sim) &
                   " | B=" & std_logic'image(B_sim) &
                   " | C=" & std_logic'image(C_sim) &
                   " | D=" & std_logic'image(D_sim) &
                   " | E=" & std_logic'image(E_sim) &
                   " || sig1=" & std_logic'image(sig1) &
                   " | sig2=" & std_logic'image(sig2) &
                   " | sig3=" & std_logic'image(sig3) &
                   " | sig4=" & std_logic'image(sig4) &
                   " || Y=" & std_logic'image(Y_sim);

            assert (Y_sim = Y_calc)
                report "Failure"
                severity failure;

        end loop;

        report "Test ok (no assert...)";
        wait;

    end process;

end monequlogtestbench_Arch;