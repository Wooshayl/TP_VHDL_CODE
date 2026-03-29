library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity alarmetestbench is
end alarmetestbench;

architecture alarmetestbench_Arch of alarmetestbench is

    component alarme is
        port (
            P1    : in  std_logic;
            P2    : in  std_logic;
            F1    : in  std_logic;
            F2    : in  std_logic;
            F3    : in  std_logic;
            F4    : in  std_logic;
            F5    : in  std_logic;
            night : in  std_logic;
            alarm : out std_logic
        );
    end component;

    signal P1_sim, P2_sim         : std_logic := '0';
    signal F1_sim, F2_sim, F3_sim : std_logic := '0';
    signal F4_sim, F5_sim         : std_logic := '0';
    signal night_sim              : std_logic := '0';
    signal alarm_sim              : std_logic := '0';
    signal alarm_calc             : std_logic := '0';

begin

    MyComponentalarmeunderTest : alarme
        port map (
            P1    => P1_sim,
            P2    => P2_sim,
            F1    => F1_sim,
            F2    => F2_sim,
            F3    => F3_sim,
            F4    => F4_sim,
            F5    => F5_sim,
            night => night_sim,
            alarm => alarm_sim
        );

    -- Calcul théorique de référence
    alarm_calc <= night_sim and ((not P1_sim) or (not P2_sim) or
                                 (not F1_sim) or (not F2_sim) or (not F3_sim) or
                                 (not F4_sim) or (not F5_sim));

    -- 2^8 = 256 combinaisons
    MyStimulus_Proc : process
    begin

        for i in 0 to 255 loop

            night_sim <= to_unsigned(i, 8)(7);
            P1_sim    <= to_unsigned(i, 8)(6);
            P2_sim    <= to_unsigned(i, 8)(5);
            F1_sim    <= to_unsigned(i, 8)(4);
            F2_sim    <= to_unsigned(i, 8)(3);
            F3_sim    <= to_unsigned(i, 8)(2);
            F4_sim    <= to_unsigned(i, 8)(1);
            F5_sim    <= to_unsigned(i, 8)(0);

            wait for 100 us;

            report "night=" & std_logic'image(night_sim) &
                   " | P1=" & std_logic'image(P1_sim) &
                   " | P2=" & std_logic'image(P2_sim) &
                   " | F1=" & std_logic'image(F1_sim) &
                   " | F2=" & std_logic'image(F2_sim) &
                   " | F3=" & std_logic'image(F3_sim) &
                   " | F4=" & std_logic'image(F4_sim) &
                   " | F5=" & std_logic'image(F5_sim) &
                   " || alarm=" & std_logic'image(alarm_sim);

            assert (alarm_sim = alarm_calc)
                report "Failiure "
                severity failure;

        end loop;

        report "Test ok (no assert...)";
        wait;

    end process;

end alarmetestbench_Arch;