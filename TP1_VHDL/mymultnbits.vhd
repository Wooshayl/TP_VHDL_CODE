library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity myMultNbits is
  generic (
    N : integer := 4
  );
  port (
    a : in  std_logic_vector(N-1 downto 0);
    b : in  std_logic_vector(N-1 downto 0);
    p : out std_logic_vector(2*N-1 downto 0)
  );
end myMultNbits;

architecture myMultNbits_DataFlow of myMultNbits is
begin
  p <= std_logic_vector(unsigned(a) * unsigned(b));
end myMultNbits_DataFlow;
