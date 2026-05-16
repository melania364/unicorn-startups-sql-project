
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,Naomi Ayoví >
-- Create date: <Create Date , Viernes, 15 de Mayo 2026>
-- Description:	<Description,,Procedimiento alamacenado para elaborar insert automáticos>
-- =============================================
CREATE PROCEDURE Insertar_Unicorn
@STARTUP_NAME nvarchar (50),
@INDUSTRY nvarchar(50),
@FOUNDING_YEAR smallint,
@UNICORN_ENTRY_YEAR smallint,
@PROFIT_LOSS_FY22 decimal(20, 2),
@CURRENT_VALUATION nvarchar(50),
@ACQUISITIONS tinyint,
@STATUS nvarchar(50),
@ESCALA_PRO_LOSS varchar(50)
AS
BEGIN

INSERT INTO Unicorn_Startups (

    STARTUP_NAME,
    INDUSTRY,
    FOUNDING_YEAR,
    UNICORN_ENTRY_YEAR ,
    PROFIT_LOSS_FY22 ,
    CURRENT_VALUATION,
    ACQUISITIONS,
    STATUS,
    ESCALA_PRO_LOSS 
)

Values (

    @STARTUP_NAME,
    @INDUSTRY,
    @FOUNDING_YEAR,
    @UNICORN_ENTRY_YEAR ,
    @PROFIT_LOSS_FY22 ,
    @CURRENT_VALUATION,
    @ACQUISITIONS,
    @STATUS,
    @ESCALA_PRO_LOSS 
 
 );

END;

