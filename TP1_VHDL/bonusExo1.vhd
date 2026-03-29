library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity bonusExo1 is
    generic (
        N : integer := 4
    );
    port (
        A      : in  std_logic_vector(N-1 downto 0);
        B      : in  std_logic_vector(N-1 downto 0);
        C      : in  std_logic_vector(N-1 downto 0);
        D      : in  std_logic_vector(N-1 downto 0);
        Pab    : out std_logic_vector(2*N-1 downto 0);   
        Pcd    : out std_logic_vector(2*N-1 downto 0);   
        S      : out std_logic_vector(2*N downto 0);     
        ovf_ab : out std_logic;                          -- overflow A×B
        ovf_cd : out std_logic                           -- overflow C×D
    );
end bonusExo1;

architecture bonusExo1arch of bonusExo1 is

    -- Signaux intermédiaires
    signal My_Pab     : std_logic_vector(2*N-1 downto 0);
    signal My_Pcd     : std_logic_vector(2*N-1 downto 0);
    -- Extension à 2N+1 bits pour éviter le débordement lors de l'addition
    signal My_Pab_ext : std_logic_vector(2*N downto 0);
    signal My_Pcd_ext : std_logic_vector(2*N downto 0);

begin

    -- Calcul des produits sur 2N bits
    My_Pab <= std_logic_vector(unsigned(A) * unsigned(B));
    My_Pcd <= std_logic_vector(unsigned(C) * unsigned(D));

    -- Extension à 2N+1 bits pour l'addition
    My_Pab_ext <= '0' & My_Pab;
    My_Pcd_ext <= '0' & My_Pcd;

    -- Sorties
    Pab <= My_Pab;
    Pcd <= My_Pcd;
    S   <= std_logic_vector(unsigned(My_Pab_ext) + unsigned(My_Pcd_ext));

    -- Overflow : '1' si les bits hauts [2N-1 downto N] sont non nuls
    ovf_ab <= '0' when My_Pab(2*N-1 downto N) = std_logic_vector(to_unsigned(0, N)) else '1';
    ovf_cd <= '0' when My_Pcd(2*N-1 downto N) = std_logic_vector(to_unsigned(0, N)) else '1';

end bonusExo1arch;