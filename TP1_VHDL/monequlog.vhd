library IEEE;
use IEEE.std_logic_1164.all;

entity monequlog is
    port (
        A : in  std_logic;
        B : in  std_logic;
        C : in  std_logic;
        D : in  std_logic;
        E : in  std_logic;
        Y : out std_logic
    );
end monequlog;

architecture monequlogarch of monequlog is

    -- Signaux intermédiaires pour les calculs
    signal sig1 : std_logic; -- A or B
    signal sig2 : std_logic; -- not D
    signal sig3 : std_logic; -- C or (not D)
    signal sig4 : std_logic; -- (A or B) and (C or not D)

begin

    -- Y = ((A + B) . (C + D_barre)) XOR E
    sig1 <= A or B;
    sig2 <= not D;
    sig3 <= C or sig2;
    sig4 <= sig1 and sig3;
    Y    <= sig4 xor E;

end monequlogarch;