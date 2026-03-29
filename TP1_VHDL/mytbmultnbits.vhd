-- mytbmultnbits.vhd
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity myMultNbitstestbench is
end myMultNbitstestbench;

architecture myMultNbitstestbench_Arch of myMultNbitstestbench is

  component myMultNbits is
    generic  (N : integer );
    port (
      a : in  std_logic_vector(N-1 downto 0);
      b : in  std_logic_vector(N-1 downto 0);
      p : out std_logic_vector(2*N-1 downto 0)
    );
  end component;

  constant N : integer :=4 ;

  signal a_sim : std_logic_vector(N-1 downto 0) := (others => '0');
  signal b_sim : std_logic_vector(N-1 downto 0) := (others => '0');
  signal p_sim : std_logic_vector(2*N-1 downto 0) := (others => '0');

begin

  MyComponentMultNbitsunderTest : myMultNbits
    generic map ( N => N )
    port map (
      a => a_sim,
      b => b_sim,
      p => p_sim
    );

  MyStimulus_Proc : process
  begin
    for i in 0 to (2**N)-1 loop
      for j in 0 to (2**N)-1 loop
        a_sim <= std_logic_vector(to_unsigned(i, N));
        b_sim <= std_logic_vector(to_unsigned(j, N));

        wait for 100 ns;


        report "a=" & integer'image(i) &
               " | b=" & integer'image(j) &
               " || p=" & integer'image(to_integer(unsigned(p_sim)));
        assert unsigned(p_sim) = resize(unsigned(a_sim) * unsigned(b_sim), 2*N)  report "Failure"  severity failure;
      end loop;
    end loop;

    report "Test ok (no assert...)";
    wait;
  end process;
end myMultNbitstestbench_Arch;
