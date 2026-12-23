--Scalar function

CREATE FUNCTION fn_PremiumWithNoClaimDiscount
(
    @Premium DECIMAL(10,2),
    @NoClaimYears INT
)
RETURNS DECIMAL(10,2)
AS
BEGIN

    DECLARE @FinalPremium DECIMAL(10,2);

    SET @FinalPremium =
        CASE
            WHEN @NoClaimYears >= 3
                THEN @Premium * 0.90

            WHEN @NoClaimYears >= 1
                THEN @Premium * 0.95

            ELSE @Premium
        END;

    RETURN @FinalPremium;

END;
GO

SELECT dbo.fn_PremiumWithNoClaimDiscount(10000, 3)
AS DiscountedPremium;

--Table-valued function

CREATE FUNCTION fn_AgentRenewalQuotes
(
    @AgentID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        PolicyID,
        CustomerID,
        AgentID,
        Premium AS CurrentPremium,
        dbo.fn_PremiumWithNoClaimDiscount
        (
            Premium,
            NoClaimYears
        ) AS RenewalPremium,
        PolicyEndDate
    FROM Policies
    WHERE AgentID = @AgentID
      AND Status = 'Active'
);
GO

SELECT *
FROM dbo.fn_AgentRenewalQuotes(10);