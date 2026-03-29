library IEEE;
use IEEE.std_logic_1164.all;

entity bonusExo2 is
end bonusExo2;

architecture bonusExo2_Arch of bonusExo2 is

    -- Signaux du système
    signal R  : std_logic := '0';
    signal S  : std_logic := '0';
    signal Q  : std_logic := '1';  -- état initial Q=1
    signal QB : std_logic := '0';  -- état initial QB=0

begin

    -- Equations du système avec délai de 1ns
    QB <= R and Q  after 1 ns;
    Q  <= S nand QB after 1 ns;

    -- Process de stimulation : on reproduit le chronogramme de la slide
    MyStimulus_Proc : process
    begin

        -- t=0 : R=0, S=0 → système au repos
        R <= '0';
        S <= '0';
        wait for 5 ns;

        -- t=5ns : R passe à '1' → QB va basculer
        R <= '1';
        S <= '0';
        wait for 10 ns;

        -- t=15ns : R repasse à '0'
        R <= '0';
        S <= '0';
        wait for 5 ns;

          -- t=20ns : R repasse à '0'
        R <= '0';
        S <= '1';
        wait for 5 ns;

        -- t=25ns : R=1 ET S=1 
        R <= '1';
        S <= '1';
        wait for 20 ns;

        -- t=45ns : fin de simulation
        report "Fin de simulation";
        wait;

    end process;

end bonusExo2_Arch;