library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_newspaper_vending is
end tb_newspaper_vending;

architecture RTL of tb_newspaper_vending is

    signal clk       : STD_LOGIC := '0';
    signal reset     : STD_LOGIC := '0';
    signal nickel    : STD_LOGIC := '0';
    signal dime      : STD_LOGIC := '0';
    signal newspaper : STD_LOGIC;
    signal vends     : integer := 0;
    signal done      : boolean := false;

begin

    DUT : entity work.newspaper_vending
        port map (
            clk       => clk,
            reset     => reset,
            nickel    => nickel,
            dime      => dime,
            newspaper => newspaper
        );

    process
begin
    while not done loop
        clk <= '0';
        wait for 5 ns;
        clk <= '1';
        wait for 5 ns;
    end loop;
    wait;
end process;

    process
    begin

        reset <= '1';
        wait for 10 ns;

        reset <= '0';
        wait for 10 ns;

        nickel <= '1';
        wait for 10 ns;
        nickel <= '0';
        wait for 10 ns;

        nickel <= '1';
        wait for 10 ns;
        nickel <= '0';
        wait for 10 ns;

        nickel <= '1';
        wait for 10 ns;
        nickel <= '0';
        wait for 20 ns;

        dime <= '1';
        wait for 10 ns;
        dime <= '0';
        wait for 10 ns;

        nickel <= '1';
        wait for 10 ns;
        nickel <= '0';
        wait for 20 ns;

        nickel <= '1';
        wait for 10 ns;
        nickel <= '0';
        wait for 10 ns;

        dime <= '1';
        wait for 10 ns;
        dime <= '0';
        wait for 20 ns;

        -- Two dimes: 10c + 10c (testbench previously sent only one dime here)
        dime <= '1';
        wait for 10 ns;
        dime <= '0';
        wait for 10 ns;

        dime <= '1';
        wait for 10 ns;
        dime <= '0';
        wait for 20 ns;

        -- Four transactions (5+5+5, 10+5, 5+10, 10+10) must give four newspapers
        assert vends = 4
            report "FAIL: expected 4 newspapers, got " & integer'image(vends)
            severity error;
        if vends = 4 then
            report "PASS: 4 transactions, 4 newspapers dispensed";
        end if;
        report "Simulation completed";
        done <= true;
        wait;

    end process;

    -- Count dispense pulses
    process(clk)
    begin
        if rising_edge(clk) then
            if newspaper = '1' then
                vends <= vends + 1;
            end if;
        end if;
    end process;

end RTL;