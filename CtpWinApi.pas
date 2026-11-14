unit CtpWinApi;
{ 自动生成: 由 tools/gen_ctp_pas.py 从 CTP C++ 头文件翻译而来, 请勿手改。
   类型别名 + 结构体与 MSVC x64 布局逐一校验(SizeOf 断言), 虚表索引与头文件声明顺序一致。 }

interface

type
  TThostFtdcTraderIDType = array[0..20] of AnsiChar;
  TThostFtdcInvestorIDType = array[0..12] of AnsiChar;
  TThostFtdcBrokerIDType = array[0..10] of AnsiChar;
  TThostFtdcBrokerAbbrType = array[0..8] of AnsiChar;
  TThostFtdcBrokerNameType = array[0..80] of AnsiChar;
  TThostFtdcOldExchangeInstIDType = array[0..30] of AnsiChar;
  TThostFtdcExchangeInstIDType = array[0..80] of AnsiChar;
  TThostFtdcOrderRefType = array[0..12] of AnsiChar;
  TThostFtdcParticipantIDType = array[0..10] of AnsiChar;
  TThostFtdcUserIDType = array[0..15] of AnsiChar;
  TThostFtdcPasswordType = array[0..40] of AnsiChar;
  TThostFtdcClientIDType = array[0..10] of AnsiChar;
  TThostFtdcInstrumentIDType = array[0..80] of AnsiChar;
  TThostFtdcOldInstrumentIDType = array[0..30] of AnsiChar;
  TThostFtdcInstrumentCodeType = array[0..30] of AnsiChar;
  TThostFtdcMarketIDType = array[0..30] of AnsiChar;
  TThostFtdcProductNameType = array[0..20] of AnsiChar;
  TThostFtdcExchangeIDType = array[0..8] of AnsiChar;
  TThostFtdcExchangeNameType = array[0..60] of AnsiChar;
  TThostFtdcExchangeAbbrType = array[0..8] of AnsiChar;
  TThostFtdcExchangeFlagType = array[0..1] of AnsiChar;
  TThostFtdcMacAddressType = array[0..20] of AnsiChar;
  TThostFtdcDeviceTagType = array[0..40] of AnsiChar;
  TThostFtdcSystemIDType = array[0..20] of AnsiChar;
  TThostFtdcClientLoginRemarkType = array[0..150] of AnsiChar;
  TThostFtdcExchangePropertyType = AnsiChar;
  TThostFtdcDateType = array[0..8] of AnsiChar;
  TThostFtdcTimeType = array[0..8] of AnsiChar;
  TThostFtdcLongTimeType = array[0..12] of AnsiChar;
  TThostFtdcInstrumentNameType = array[0..20] of AnsiChar;
  TThostFtdcSettlementGroupIDType = array[0..8] of AnsiChar;
  TThostFtdcOrderSysIDType = array[0..20] of AnsiChar;
  TThostFtdcTradeIDType = array[0..20] of AnsiChar;
  TThostFtdcCommandTypeType = array[0..64] of AnsiChar;
  TThostFtdcOldIPAddressType = array[0..15] of AnsiChar;
  TThostFtdcIPAddressType = array[0..32] of AnsiChar;
  TThostFtdcIPPortType = Integer;
  TThostFtdcProductInfoType = array[0..10] of AnsiChar;
  TThostFtdcProtocolInfoType = array[0..10] of AnsiChar;
  TThostFtdcBusinessUnitType = array[0..20] of AnsiChar;
  TThostFtdcDepositSeqNoType = array[0..14] of AnsiChar;
  TThostFtdcIdentifiedCardNoType = array[0..50] of AnsiChar;
  TThostFtdcIdCardTypeType = AnsiChar;
  TThostFtdcOrderLocalIDType = array[0..12] of AnsiChar;
  TThostFtdcUserNameType = array[0..80] of AnsiChar;
  TThostFtdcPartyNameType = array[0..80] of AnsiChar;
  TThostFtdcErrorMsgType = array[0..80] of AnsiChar;
  TThostFtdcFieldNameType = array[0..2048] of AnsiChar;
  TThostFtdcFieldContentType = array[0..2048] of AnsiChar;
  TThostFtdcSystemNameType = array[0..40] of AnsiChar;
  TThostFtdcContentType = array[0..500] of AnsiChar;
  TThostFtdcInvestorRangeType = AnsiChar;
  TThostFtdcDepartmentRangeType = AnsiChar;
  TThostFtdcDataSyncStatusType = AnsiChar;
  TThostFtdcBrokerDataSyncStatusType = AnsiChar;
  TThostFtdcExchangeConnectStatusType = AnsiChar;
  TThostFtdcTraderConnectStatusType = AnsiChar;
  TThostFtdcFunctionCodeType = AnsiChar;
  TThostFtdcBrokerFunctionCodeType = AnsiChar;
  TThostFtdcOrderActionStatusType = AnsiChar;
  TThostFtdcOrderStatusType = AnsiChar;
  TThostFtdcOrderSubmitStatusType = AnsiChar;
  TThostFtdcPositionDateType = AnsiChar;
  TThostFtdcPositionDateTypeType = AnsiChar;
  TThostFtdcTradingRoleType = AnsiChar;
  TThostFtdcProductClassType = AnsiChar;
  TThostFtdcAPIProductClassType = AnsiChar;
  TThostFtdcInstLifePhaseType = AnsiChar;
  TThostFtdcDirectionType = AnsiChar;
  TThostFtdcPositionTypeType = AnsiChar;
  TThostFtdcPosiDirectionType = AnsiChar;
  TThostFtdcSysSettlementStatusType = AnsiChar;
  TThostFtdcRatioAttrType = AnsiChar;
  TThostFtdcHedgeFlagType = AnsiChar;
  TThostFtdcBillHedgeFlagType = AnsiChar;
  TThostFtdcClientIDTypeType = AnsiChar;
  TThostFtdcOrderPriceTypeType = AnsiChar;
  TThostFtdcOffsetFlagType = AnsiChar;
  TThostFtdcForceCloseReasonType = AnsiChar;
  TThostFtdcOrderTypeType = AnsiChar;
  TThostFtdcTimeConditionType = AnsiChar;
  TThostFtdcVolumeConditionType = AnsiChar;
  TThostFtdcContingentConditionType = AnsiChar;
  TThostFtdcActionFlagType = AnsiChar;
  TThostFtdcTradingRightType = AnsiChar;
  TThostFtdcOrderSourceType = AnsiChar;
  TThostFtdcTradeTypeType = AnsiChar;
  TThostFtdcSpecPosiTypeType = AnsiChar;
  TThostFtdcPriceSourceType = AnsiChar;
  TThostFtdcInstrumentStatusType = AnsiChar;
  TThostFtdcInstStatusEnterReasonType = AnsiChar;
  TThostFtdcOrderActionRefType = Integer;
  TThostFtdcInstallCountType = Integer;
  TThostFtdcInstallIDType = Integer;
  TThostFtdcErrorIDType = Integer;
  TThostFtdcSettlementIDType = Integer;
  TThostFtdcVolumeType = Integer;
  TThostFtdcFrontIDType = Integer;
  TThostFtdcSessionIDType = Integer;
  TThostFtdcSequenceNoType = Integer;
  TThostFtdcCommandNoType = Integer;
  TThostFtdcMillisecType = Integer;
  TThostFtdcSecType = Integer;
  TThostFtdcVolumeMultipleType = Integer;
  TThostFtdcTradingSegmentSNType = Integer;
  TThostFtdcRequestIDType = Integer;
  TThostFtdcYearType = Integer;
  TThostFtdcMonthType = Integer;
  TThostFtdcBoolType = Integer;
  TThostFtdcPriceType = Double;
  TThostFtdcCombOffsetFlagType = array[0..4] of AnsiChar;
  TThostFtdcCombHedgeFlagType = array[0..4] of AnsiChar;
  TThostFtdcRatioType = Double;
  TThostFtdcMoneyType = Double;
  TThostFtdcLargeVolumeType = Double;
  TThostFtdcSequenceSeriesType = SmallInt;
  TThostFtdcCommPhaseNoType = SmallInt;
  TThostFtdcSequenceLabelType = array[0..1] of AnsiChar;
  TThostFtdcUnderlyingMultipleType = Double;
  TThostFtdcPriorityType = Integer;
  TThostFtdcContractCodeType = array[0..40] of AnsiChar;
  TThostFtdcCityType = array[0..50] of AnsiChar;
  TThostFtdcIsStockType = array[0..10] of AnsiChar;
  TThostFtdcChannelType = array[0..50] of AnsiChar;
  TThostFtdcAddressType = array[0..100] of AnsiChar;
  TThostFtdcZipCodeType = array[0..6] of AnsiChar;
  TThostFtdcTelephoneType = array[0..40] of AnsiChar;
  TThostFtdcFaxType = array[0..40] of AnsiChar;
  TThostFtdcMobileType = array[0..40] of AnsiChar;
  TThostFtdcEMailType = array[0..40] of AnsiChar;
  TThostFtdcMemoType = array[0..160] of AnsiChar;
  TThostFtdcCompanyCodeType = array[0..50] of AnsiChar;
  TThostFtdcWebsiteType = array[0..50] of AnsiChar;
  TThostFtdcTaxNoType = array[0..30] of AnsiChar;
  TThostFtdcBatchStatusType = AnsiChar;
  TThostFtdcPropertyIDType = array[0..32] of AnsiChar;
  TThostFtdcPropertyNameType = array[0..64] of AnsiChar;
  TThostFtdcLicenseNoType = array[0..50] of AnsiChar;
  TThostFtdcAgentIDType = array[0..12] of AnsiChar;
  TThostFtdcAgentNameType = array[0..40] of AnsiChar;
  TThostFtdcAgentGroupIDType = array[0..12] of AnsiChar;
  TThostFtdcAgentGroupNameType = array[0..40] of AnsiChar;
  TThostFtdcReturnStyleType = AnsiChar;
  TThostFtdcReturnPatternType = AnsiChar;
  TThostFtdcReturnLevelType = AnsiChar;
  TThostFtdcReturnStandardType = AnsiChar;
  TThostFtdcMortgageTypeType = AnsiChar;
  TThostFtdcInvestorSettlementParamIDType = AnsiChar;
  TThostFtdcExchangeSettlementParamIDType = AnsiChar;
  TThostFtdcSystemParamIDType = AnsiChar;
  TThostFtdcTradeParamIDType = AnsiChar;
  TThostFtdcSettlementParamValueType = array[0..255] of AnsiChar;
  TThostFtdcCounterIDType = array[0..32] of AnsiChar;
  TThostFtdcInvestorGroupNameType = array[0..40] of AnsiChar;
  TThostFtdcBrandCodeType = array[0..256] of AnsiChar;
  TThostFtdcWarehouseType = array[0..256] of AnsiChar;
  TThostFtdcProductDateType = array[0..40] of AnsiChar;
  TThostFtdcGradeType = array[0..40] of AnsiChar;
  TThostFtdcClassifyType = array[0..40] of AnsiChar;
  TThostFtdcPositionType = array[0..40] of AnsiChar;
  TThostFtdcYieldlyType = array[0..40] of AnsiChar;
  TThostFtdcWeightType = array[0..40] of AnsiChar;
  TThostFtdcSubEntryFundNoType = Integer;
  TThostFtdcFileIDType = AnsiChar;
  TThostFtdcFileNameType = array[0..256] of AnsiChar;
  TThostFtdcFileTypeType = AnsiChar;
  TThostFtdcFileFormatType = AnsiChar;
  TThostFtdcFileUploadStatusType = AnsiChar;
  TThostFtdcTransferDirectionType = AnsiChar;
  TThostFtdcUploadModeType = array[0..20] of AnsiChar;
  TThostFtdcAccountIDType = array[0..12] of AnsiChar;
  TThostFtdcBankFlagType = array[0..3] of AnsiChar;
  TThostFtdcBankAccountType = array[0..40] of AnsiChar;
  TThostFtdcOpenNameType = array[0..60] of AnsiChar;
  TThostFtdcOpenBankType = array[0..100] of AnsiChar;
  TThostFtdcBankNameType = array[0..100] of AnsiChar;
  TThostFtdcPublishPathType = array[0..256] of AnsiChar;
  TThostFtdcOperatorIDType = array[0..64] of AnsiChar;
  TThostFtdcMonthCountType = Integer;
  TThostFtdcAdvanceMonthArrayType = array[0..12] of AnsiChar;
  TThostFtdcDateExprType = array[0..1024] of AnsiChar;
  TThostFtdcInstrumentIDExprType = array[0..40] of AnsiChar;
  TThostFtdcInstrumentNameExprType = array[0..40] of AnsiChar;
  TThostFtdcSpecialCreateRuleType = AnsiChar;
  TThostFtdcBasisPriceTypeType = AnsiChar;
  TThostFtdcProductLifePhaseType = AnsiChar;
  TThostFtdcDeliveryModeType = AnsiChar;
  TThostFtdcLogLevelType = array[0..32] of AnsiChar;
  TThostFtdcProcessNameType = array[0..256] of AnsiChar;
  TThostFtdcOperationMemoType = array[0..1024] of AnsiChar;
  TThostFtdcFundIOTypeType = AnsiChar;
  TThostFtdcFundTypeType = AnsiChar;
  TThostFtdcFundDirectionType = AnsiChar;
  TThostFtdcFundStatusType = AnsiChar;
  TThostFtdcBillNoType = array[0..14] of AnsiChar;
  TThostFtdcBillNameType = array[0..32] of AnsiChar;
  TThostFtdcPublishStatusType = AnsiChar;
  TThostFtdcEnumValueIDType = array[0..64] of AnsiChar;
  TThostFtdcEnumValueTypeType = array[0..32] of AnsiChar;
  TThostFtdcEnumValueLabelType = array[0..64] of AnsiChar;
  TThostFtdcEnumValueResultType = array[0..32] of AnsiChar;
  TThostFtdcSystemStatusType = AnsiChar;
  TThostFtdcSettlementStatusType = AnsiChar;
  TThostFtdcRangeIntTypeType = array[0..32] of AnsiChar;
  TThostFtdcRangeIntFromType = array[0..32] of AnsiChar;
  TThostFtdcRangeIntToType = array[0..32] of AnsiChar;
  TThostFtdcFunctionIDType = array[0..24] of AnsiChar;
  TThostFtdcFunctionValueCodeType = array[0..256] of AnsiChar;
  TThostFtdcFunctionNameType = array[0..64] of AnsiChar;
  TThostFtdcRoleIDType = array[0..10] of AnsiChar;
  TThostFtdcRoleNameType = array[0..40] of AnsiChar;
  TThostFtdcDescriptionType = array[0..400] of AnsiChar;
  TThostFtdcCombineIDType = array[0..24] of AnsiChar;
  TThostFtdcCombineTypeType = array[0..24] of AnsiChar;
  TThostFtdcInvestorTypeType = AnsiChar;
  TThostFtdcBrokerTypeType = AnsiChar;
  TThostFtdcRiskLevelType = AnsiChar;
  TThostFtdcFeeAcceptStyleType = AnsiChar;
  TThostFtdcPasswordTypeType = AnsiChar;
  TThostFtdcAlgorithmType = AnsiChar;
  TThostFtdcIncludeCloseProfitType = AnsiChar;
  TThostFtdcAllWithoutTradeType = AnsiChar;
  TThostFtdcCommentType = array[0..30] of AnsiChar;
  TThostFtdcVersionType = array[0..3] of AnsiChar;
  TThostFtdcTradeCodeType = array[0..6] of AnsiChar;
  TThostFtdcTradeDateType = array[0..8] of AnsiChar;
  TThostFtdcTradeTimeType = array[0..8] of AnsiChar;
  TThostFtdcTradeSerialType = array[0..8] of AnsiChar;
  TThostFtdcTradeSerialNoType = Integer;
  TThostFtdcFutureIDType = array[0..10] of AnsiChar;
  TThostFtdcBankIDType = array[0..3] of AnsiChar;
  TThostFtdcBankBrchIDType = array[0..4] of AnsiChar;
  TThostFtdcBankBranchIDType = array[0..10] of AnsiChar;
  TThostFtdcOperNoType = array[0..16] of AnsiChar;
  TThostFtdcDeviceIDType = array[0..2] of AnsiChar;
  TThostFtdcRecordNumType = array[0..6] of AnsiChar;
  TThostFtdcFutureAccountType = array[0..21] of AnsiChar;
  TThostFtdcFuturePwdFlagType = AnsiChar;
  TThostFtdcTransferTypeType = AnsiChar;
  TThostFtdcFutureAccPwdType = array[0..16] of AnsiChar;
  TThostFtdcCurrencyCodeType = array[0..3] of AnsiChar;
  TThostFtdcRetCodeType = array[0..4] of AnsiChar;
  TThostFtdcRetInfoType = array[0..128] of AnsiChar;
  TThostFtdcTradeAmtType = array[0..19] of AnsiChar;
  TThostFtdcUseAmtType = array[0..19] of AnsiChar;
  TThostFtdcFetchAmtType = array[0..19] of AnsiChar;
  TThostFtdcTransferValidFlagType = AnsiChar;
  TThostFtdcCertCodeType = array[0..20] of AnsiChar;
  TThostFtdcReasonType = AnsiChar;
  TThostFtdcFundProjectIDType = array[0..4] of AnsiChar;
  TThostFtdcSexType = AnsiChar;
  TThostFtdcProfessionType = array[0..100] of AnsiChar;
  TThostFtdcNationalType = array[0..30] of AnsiChar;
  TThostFtdcProvinceType = array[0..50] of AnsiChar;
  TThostFtdcRegionType = array[0..15] of AnsiChar;
  TThostFtdcCountryType = array[0..15] of AnsiChar;
  TThostFtdcCompanyTypeType = array[0..15] of AnsiChar;
  TThostFtdcBusinessScopeType = array[0..1000] of AnsiChar;
  TThostFtdcCapitalCurrencyType = array[0..3] of AnsiChar;
  TThostFtdcUserTypeType = AnsiChar;
  TThostFtdcBranchIDType = array[0..8] of AnsiChar;
  TThostFtdcRateTypeType = AnsiChar;
  TThostFtdcNoteTypeType = AnsiChar;
  TThostFtdcSettlementStyleType = AnsiChar;
  TThostFtdcBrokerDNSType = array[0..255] of AnsiChar;
  TThostFtdcSentenceType = array[0..500] of AnsiChar;
  TThostFtdcSettlementBillTypeType = AnsiChar;
  TThostFtdcUserRightTypeType = AnsiChar;
  TThostFtdcMarginPriceTypeType = AnsiChar;
  TThostFtdcBillGenStatusType = AnsiChar;
  TThostFtdcAlgoTypeType = AnsiChar;
  TThostFtdcHandlePositionAlgoIDType = AnsiChar;
  TThostFtdcFindMarginRateAlgoIDType = AnsiChar;
  TThostFtdcHandleTradingAccountAlgoIDType = AnsiChar;
  TThostFtdcPersonTypeType = AnsiChar;
  TThostFtdcQueryInvestorRangeType = AnsiChar;
  TThostFtdcInvestorRiskStatusType = AnsiChar;
  TThostFtdcLegIDType = Integer;
  TThostFtdcLegMultipleType = Integer;
  TThostFtdcImplyLevelType = Integer;
  TThostFtdcClearAccountType = array[0..32] of AnsiChar;
  TThostFtdcOrganNOType = array[0..5] of AnsiChar;
  TThostFtdcClearbarchIDType = array[0..5] of AnsiChar;
  TThostFtdcUserEventTypeType = AnsiChar;
  TThostFtdcUserEventInfoType = array[0..1024] of AnsiChar;
  TThostFtdcCloseStyleType = AnsiChar;
  TThostFtdcStatModeType = AnsiChar;
  TThostFtdcParkedOrderStatusType = AnsiChar;
  TThostFtdcParkedOrderIDType = array[0..12] of AnsiChar;
  TThostFtdcParkedOrderActionIDType = array[0..12] of AnsiChar;
  TThostFtdcVirDealStatusType = AnsiChar;
  TThostFtdcOrgSystemIDType = AnsiChar;
  TThostFtdcVirTradeStatusType = AnsiChar;
  TThostFtdcVirBankAccTypeType = AnsiChar;
  TThostFtdcVirementStatusType = AnsiChar;
  TThostFtdcVirementAvailAbilityType = AnsiChar;
  TThostFtdcVirementTradeCodeType = AnsiChar;
  TThostFtdcPhotoTypeNameType = array[0..40] of AnsiChar;
  TThostFtdcPhotoTypeIDType = array[0..4] of AnsiChar;
  TThostFtdcPhotoNameType = array[0..160] of AnsiChar;
  TThostFtdcTopicIDType = Integer;
  TThostFtdcReportTypeIDType = array[0..2] of AnsiChar;
  TThostFtdcCharacterIDType = array[0..4] of AnsiChar;
  TThostFtdcAMLParamIDType = array[0..20] of AnsiChar;
  TThostFtdcAMLInvestorTypeType = array[0..2] of AnsiChar;
  TThostFtdcAMLIdCardTypeType = array[0..2] of AnsiChar;
  TThostFtdcAMLTradeDirectType = array[0..2] of AnsiChar;
  TThostFtdcAMLTradeModelType = array[0..2] of AnsiChar;
  TThostFtdcAMLOpParamValueType = Double;
  TThostFtdcAMLCustomerCardTypeType = array[0..80] of AnsiChar;
  TThostFtdcAMLInstitutionNameType = array[0..64] of AnsiChar;
  TThostFtdcAMLDistrictIDType = array[0..6] of AnsiChar;
  TThostFtdcAMLRelationShipType = array[0..2] of AnsiChar;
  TThostFtdcAMLInstitutionTypeType = array[0..2] of AnsiChar;
  TThostFtdcAMLInstitutionIDType = array[0..12] of AnsiChar;
  TThostFtdcAMLAccountTypeType = array[0..4] of AnsiChar;
  TThostFtdcAMLTradingTypeType = array[0..6] of AnsiChar;
  TThostFtdcAMLTransactClassType = array[0..6] of AnsiChar;
  TThostFtdcAMLCapitalIOType = array[0..2] of AnsiChar;
  TThostFtdcAMLSiteType = array[0..9] of AnsiChar;
  TThostFtdcAMLCapitalPurposeType = array[0..128] of AnsiChar;
  TThostFtdcAMLReportTypeType = array[0..1] of AnsiChar;
  TThostFtdcAMLSerialNoType = array[0..4] of AnsiChar;
  TThostFtdcAMLStatusType = array[0..1] of AnsiChar;
  TThostFtdcAMLGenStatusType = AnsiChar;
  TThostFtdcAMLSeqCodeType = array[0..64] of AnsiChar;
  TThostFtdcAMLFileNameType = array[0..256] of AnsiChar;
  TThostFtdcAMLMoneyType = Double;
  TThostFtdcAMLFileAmountType = Integer;
  TThostFtdcCFMMCKeyType = array[0..20] of AnsiChar;
  TThostFtdcCFMMCTokenType = array[0..20] of AnsiChar;
  TThostFtdcCFMMCKeyKindType = AnsiChar;
  TThostFtdcAMLReportNameType = array[0..80] of AnsiChar;
  TThostFtdcIndividualNameType = array[0..50] of AnsiChar;
  TThostFtdcCurrencyIDType = array[0..3] of AnsiChar;
  TThostFtdcCustNumberType = array[0..35] of AnsiChar;
  TThostFtdcOrganCodeType = array[0..35] of AnsiChar;
  TThostFtdcOrganNameType = array[0..70] of AnsiChar;
  TThostFtdcSuperOrganCodeType = array[0..11] of AnsiChar;
  TThostFtdcSubBranchIDType = array[0..30] of AnsiChar;
  TThostFtdcSubBranchNameType = array[0..70] of AnsiChar;
  TThostFtdcBranchNetCodeType = array[0..30] of AnsiChar;
  TThostFtdcBranchNetNameType = array[0..70] of AnsiChar;
  TThostFtdcOrganFlagType = array[0..1] of AnsiChar;
  TThostFtdcBankCodingForFutureType = array[0..32] of AnsiChar;
  TThostFtdcBankReturnCodeType = array[0..6] of AnsiChar;
  TThostFtdcPlateReturnCodeType = array[0..4] of AnsiChar;
  TThostFtdcBankSubBranchIDType = array[0..30] of AnsiChar;
  TThostFtdcFutureBranchIDType = array[0..30] of AnsiChar;
  TThostFtdcReturnCodeType = array[0..6] of AnsiChar;
  TThostFtdcOperatorCodeType = array[0..16] of AnsiChar;
  TThostFtdcClearDepIDType = array[0..5] of AnsiChar;
  TThostFtdcClearBrchIDType = array[0..5] of AnsiChar;
  TThostFtdcClearNameType = array[0..70] of AnsiChar;
  TThostFtdcBankAccountNameType = array[0..70] of AnsiChar;
  TThostFtdcInvDepIDType = array[0..5] of AnsiChar;
  TThostFtdcInvBrchIDType = array[0..5] of AnsiChar;
  TThostFtdcMessageFormatVersionType = array[0..35] of AnsiChar;
  TThostFtdcDigestType = array[0..35] of AnsiChar;
  TThostFtdcAuthenticDataType = array[0..128] of AnsiChar;
  TThostFtdcPasswordKeyType = array[0..128] of AnsiChar;
  TThostFtdcFutureAccountNameType = array[0..128] of AnsiChar;
  TThostFtdcMobilePhoneType = array[0..20] of AnsiChar;
  TThostFtdcFutureMainKeyType = array[0..128] of AnsiChar;
  TThostFtdcFutureWorkKeyType = array[0..128] of AnsiChar;
  TThostFtdcFutureTransKeyType = array[0..128] of AnsiChar;
  TThostFtdcBankMainKeyType = array[0..128] of AnsiChar;
  TThostFtdcBankWorkKeyType = array[0..128] of AnsiChar;
  TThostFtdcBankTransKeyType = array[0..128] of AnsiChar;
  TThostFtdcBankServerDescriptionType = array[0..128] of AnsiChar;
  TThostFtdcAddInfoType = array[0..128] of AnsiChar;
  TThostFtdcDescrInfoForReturnCodeType = array[0..128] of AnsiChar;
  TThostFtdcCountryCodeType = array[0..20] of AnsiChar;
  TThostFtdcSerialType = Integer;
  TThostFtdcPlateSerialType = Integer;
  TThostFtdcBankSerialType = array[0..12] of AnsiChar;
  TThostFtdcCorrectSerialType = Integer;
  TThostFtdcFutureSerialType = Integer;
  TThostFtdcApplicationIDType = Integer;
  TThostFtdcBankProxyIDType = Integer;
  TThostFtdcFBTCoreIDType = Integer;
  TThostFtdcServerPortType = Integer;
  TThostFtdcRepealedTimesType = Integer;
  TThostFtdcRepealTimeIntervalType = Integer;
  TThostFtdcTotalTimesType = Integer;
  TThostFtdcFBTRequestIDType = Integer;
  TThostFtdcTIDType = Integer;
  TThostFtdcTradeAmountType = Double;
  TThostFtdcCustFeeType = Double;
  TThostFtdcFutureFeeType = Double;
  TThostFtdcSingleMaxAmtType = Double;
  TThostFtdcSingleMinAmtType = Double;
  TThostFtdcTotalAmtType = Double;
  TThostFtdcCertificationTypeType = AnsiChar;
  TThostFtdcFileBusinessCodeType = AnsiChar;
  TThostFtdcCashExchangeCodeType = AnsiChar;
  TThostFtdcYesNoIndicatorType = AnsiChar;
  TThostFtdcBanlanceTypeType = AnsiChar;
  TThostFtdcGenderType = AnsiChar;
  TThostFtdcFeePayFlagType = AnsiChar;
  TThostFtdcPassWordKeyTypeType = AnsiChar;
  TThostFtdcFBTPassWordTypeType = AnsiChar;
  TThostFtdcFBTEncryModeType = AnsiChar;
  TThostFtdcBankRepealFlagType = AnsiChar;
  TThostFtdcBrokerRepealFlagType = AnsiChar;
  TThostFtdcInstitutionTypeType = AnsiChar;
  TThostFtdcLastFragmentType = AnsiChar;
  TThostFtdcBankAccStatusType = AnsiChar;
  TThostFtdcMoneyAccountStatusType = AnsiChar;
  TThostFtdcManageStatusType = AnsiChar;
  TThostFtdcSystemTypeType = AnsiChar;
  TThostFtdcTxnEndFlagType = AnsiChar;
  TThostFtdcProcessStatusType = AnsiChar;
  TThostFtdcCustTypeType = AnsiChar;
  TThostFtdcFBTTransferDirectionType = AnsiChar;
  TThostFtdcOpenOrDestroyType = AnsiChar;
  TThostFtdcAvailabilityFlagType = AnsiChar;
  TThostFtdcOrganTypeType = AnsiChar;
  TThostFtdcOrganLevelType = AnsiChar;
  TThostFtdcProtocalIDType = AnsiChar;
  TThostFtdcConnectModeType = AnsiChar;
  TThostFtdcSyncModeType = AnsiChar;
  TThostFtdcBankAccTypeType = AnsiChar;
  TThostFtdcFutureAccTypeType = AnsiChar;
  TThostFtdcOrganStatusType = AnsiChar;
  TThostFtdcCCBFeeModeType = AnsiChar;
  TThostFtdcCommApiTypeType = AnsiChar;
  TThostFtdcServiceIDType = Integer;
  TThostFtdcServiceLineNoType = Integer;
  TThostFtdcServiceNameType = array[0..60] of AnsiChar;
  TThostFtdcLinkStatusType = AnsiChar;
  TThostFtdcCommApiPointerType = Integer;
  TThostFtdcPwdFlagType = AnsiChar;
  TThostFtdcSecuAccTypeType = AnsiChar;
  TThostFtdcTransferStatusType = AnsiChar;
  TThostFtdcSponsorTypeType = AnsiChar;
  TThostFtdcReqRspTypeType = AnsiChar;
  TThostFtdcFBTUserEventTypeType = AnsiChar;
  TThostFtdcBankIDByBankType = array[0..20] of AnsiChar;
  TThostFtdcBankOperNoType = array[0..3] of AnsiChar;
  TThostFtdcBankCustNoType = array[0..20] of AnsiChar;
  TThostFtdcDBOPSeqNoType = Integer;
  TThostFtdcTableNameType = array[0..60] of AnsiChar;
  TThostFtdcPKNameType = array[0..200] of AnsiChar;
  TThostFtdcPKValueType = array[0..500] of AnsiChar;
  TThostFtdcDBOperationType = AnsiChar;
  TThostFtdcSyncFlagType = AnsiChar;
  TThostFtdcTargetIDType = array[0..3] of AnsiChar;
  TThostFtdcSyncTypeType = AnsiChar;
  TThostFtdcFBETimeType = array[0..6] of AnsiChar;
  TThostFtdcFBEBankNoType = array[0..12] of AnsiChar;
  TThostFtdcFBECertNoType = array[0..12] of AnsiChar;
  TThostFtdcExDirectionType = AnsiChar;
  TThostFtdcFBEBankAccountType = array[0..32] of AnsiChar;
  TThostFtdcFBEBankAccountNameType = array[0..60] of AnsiChar;
  TThostFtdcFBEAmtType = Double;
  TThostFtdcFBEBusinessTypeType = array[0..2] of AnsiChar;
  TThostFtdcFBEPostScriptType = array[0..60] of AnsiChar;
  TThostFtdcFBERemarkType = array[0..70] of AnsiChar;
  TThostFtdcExRateType = Double;
  TThostFtdcFBEResultFlagType = AnsiChar;
  TThostFtdcFBERtnMsgType = array[0..60] of AnsiChar;
  TThostFtdcFBEExtendMsgType = array[0..60] of AnsiChar;
  TThostFtdcFBEBusinessSerialType = array[0..30] of AnsiChar;
  TThostFtdcFBESystemSerialType = array[0..20] of AnsiChar;
  TThostFtdcFBETotalExCntType = Integer;
  TThostFtdcFBEExchStatusType = AnsiChar;
  TThostFtdcFBEFileFlagType = AnsiChar;
  TThostFtdcFBEAlreadyTradeType = AnsiChar;
  TThostFtdcFBEOpenBankType = array[0..60] of AnsiChar;
  TThostFtdcFBEUserEventTypeType = AnsiChar;
  TThostFtdcFBEFileNameType = array[0..20] of AnsiChar;
  TThostFtdcFBEBatchSerialType = array[0..20] of AnsiChar;
  TThostFtdcFBEReqFlagType = AnsiChar;
  TThostFtdcNotifyClassType = AnsiChar;
  TThostFtdcRiskNofityInfoType = array[0..256] of AnsiChar;
  TThostFtdcForceCloseSceneIdType = array[0..23] of AnsiChar;
  TThostFtdcForceCloseTypeType = AnsiChar;
  TThostFtdcInstrumentIDsType = array[0..100] of AnsiChar;
  TThostFtdcRiskNotifyMethodType = AnsiChar;
  TThostFtdcRiskNotifyStatusType = AnsiChar;
  TThostFtdcRiskUserEventType = AnsiChar;
  TThostFtdcParamIDType = Integer;
  TThostFtdcParamNameType = array[0..40] of AnsiChar;
  TThostFtdcParamValueType = array[0..40] of AnsiChar;
  TThostFtdcConditionalOrderSortTypeType = AnsiChar;
  TThostFtdcSendTypeType = AnsiChar;
  TThostFtdcClientIDStatusType = AnsiChar;
  TThostFtdcIndustryIDType = array[0..16] of AnsiChar;
  TThostFtdcQuestionIDType = array[0..4] of AnsiChar;
  TThostFtdcQuestionContentType = array[0..40] of AnsiChar;
  TThostFtdcOptionIDType = array[0..12] of AnsiChar;
  TThostFtdcOptionContentType = array[0..60] of AnsiChar;
  TThostFtdcQuestionTypeType = AnsiChar;
  TThostFtdcProcessIDType = array[0..32] of AnsiChar;
  TThostFtdcSeqNoType = Integer;
  TThostFtdcUOAProcessStatusType = array[0..2] of AnsiChar;
  TThostFtdcProcessTypeType = array[0..2] of AnsiChar;
  TThostFtdcBusinessTypeType = AnsiChar;
  TThostFtdcCfmmcReturnCodeType = AnsiChar;
  TThostFtdcExReturnCodeType = Integer;
  TThostFtdcClientTypeType = AnsiChar;
  TThostFtdcExchangeIDTypeType = AnsiChar;
  TThostFtdcExClientIDTypeType = AnsiChar;
  TThostFtdcClientClassifyType = array[0..10] of AnsiChar;
  TThostFtdcUOAOrganTypeType = array[0..10] of AnsiChar;
  TThostFtdcUOACountryCodeType = array[0..10] of AnsiChar;
  TThostFtdcAreaCodeType = array[0..10] of AnsiChar;
  TThostFtdcFuturesIDType = array[0..20] of AnsiChar;
  TThostFtdcCffmcDateType = array[0..10] of AnsiChar;
  TThostFtdcCffmcTimeType = array[0..10] of AnsiChar;
  TThostFtdcNocIDType = array[0..20] of AnsiChar;
  TThostFtdcUpdateFlagType = AnsiChar;
  TThostFtdcApplyOperateIDType = AnsiChar;
  TThostFtdcApplyStatusIDType = AnsiChar;
  TThostFtdcSendMethodType = AnsiChar;
  TThostFtdcEventTypeType = array[0..32] of AnsiChar;
  TThostFtdcEventModeType = AnsiChar;
  TThostFtdcUOAAutoSendType = AnsiChar;
  TThostFtdcQueryDepthType = Integer;
  TThostFtdcDataCenterIDType = Integer;
  TThostFtdcFlowIDType = AnsiChar;
  TThostFtdcCheckLevelType = AnsiChar;
  TThostFtdcCheckNoType = Integer;
  TThostFtdcCheckStatusType = AnsiChar;
  TThostFtdcUsedStatusType = AnsiChar;
  TThostFtdcRateTemplateNameType = array[0..60] of AnsiChar;
  TThostFtdcPropertyStringType = array[0..2048] of AnsiChar;
  TThostFtdcBankAcountOriginType = AnsiChar;
  TThostFtdcMonthBillTradeSumType = AnsiChar;
  TThostFtdcFBTTradeCodeEnumType = AnsiChar;
  TThostFtdcRateTemplateIDType = array[0..8] of AnsiChar;
  TThostFtdcRiskRateType = array[0..20] of AnsiChar;
  TThostFtdcTimestampType = Integer;
  TThostFtdcInvestorIDRuleNameType = array[0..60] of AnsiChar;
  TThostFtdcInvestorIDRuleExprType = array[0..512] of AnsiChar;
  TThostFtdcLastDriftType = Integer;
  TThostFtdcLastSuccessType = Integer;
  TThostFtdcAuthKeyType = array[0..40] of AnsiChar;
  TThostFtdcSerialNumberType = array[0..16] of AnsiChar;
  TThostFtdcOTPTypeType = AnsiChar;
  TThostFtdcOTPVendorsIDType = array[0..1] of AnsiChar;
  TThostFtdcOTPVendorsNameType = array[0..60] of AnsiChar;
  TThostFtdcOTPStatusType = AnsiChar;
  TThostFtdcBrokerUserTypeType = AnsiChar;
  TThostFtdcFutureTypeType = AnsiChar;
  TThostFtdcFundEventTypeType = AnsiChar;
  TThostFtdcAccountSourceTypeType = AnsiChar;
  TThostFtdcCodeSourceTypeType = AnsiChar;
  TThostFtdcUserRangeType = AnsiChar;
  TThostFtdcTimeSpanType = array[0..8] of AnsiChar;
  TThostFtdcImportSequenceIDType = array[0..16] of AnsiChar;
  TThostFtdcByGroupType = AnsiChar;
  TThostFtdcTradeSumStatModeType = AnsiChar;
  TThostFtdcComTypeType = Integer;
  TThostFtdcUserProductIDType = array[0..32] of AnsiChar;
  TThostFtdcUserProductNameType = array[0..64] of AnsiChar;
  TThostFtdcUserProductMemoType = array[0..128] of AnsiChar;
  TThostFtdcCSRCCancelFlagType = array[0..1] of AnsiChar;
  TThostFtdcCSRCDateType = array[0..10] of AnsiChar;
  TThostFtdcCSRCInvestorNameType = array[0..200] of AnsiChar;
  TThostFtdcCSRCOpenInvestorNameType = array[0..100] of AnsiChar;
  TThostFtdcCSRCInvestorIDType = array[0..12] of AnsiChar;
  TThostFtdcCSRCIdentifiedCardNoType = array[0..50] of AnsiChar;
  TThostFtdcCSRCClientIDType = array[0..10] of AnsiChar;
  TThostFtdcCSRCBankFlagType = array[0..2] of AnsiChar;
  TThostFtdcCSRCBankAccountType = array[0..22] of AnsiChar;
  TThostFtdcCSRCOpenNameType = array[0..400] of AnsiChar;
  TThostFtdcCSRCMemoType = array[0..100] of AnsiChar;
  TThostFtdcCSRCTimeType = array[0..10] of AnsiChar;
  TThostFtdcCSRCTradeIDType = array[0..20] of AnsiChar;
  TThostFtdcCSRCExchangeInstIDType = array[0..30] of AnsiChar;
  TThostFtdcCSRCMortgageNameType = array[0..6] of AnsiChar;
  TThostFtdcCSRCReasonType = array[0..2] of AnsiChar;
  TThostFtdcIsSettlementType = array[0..1] of AnsiChar;
  TThostFtdcCSRCMoneyType = Double;
  TThostFtdcCSRCPriceType = Double;
  TThostFtdcCSRCOptionsTypeType = array[0..1] of AnsiChar;
  TThostFtdcCSRCStrikePriceType = Double;
  TThostFtdcCSRCTargetProductIDType = array[0..2] of AnsiChar;
  TThostFtdcCSRCTargetInstrIDType = array[0..30] of AnsiChar;
  TThostFtdcCommModelNameType = array[0..160] of AnsiChar;
  TThostFtdcCommModelMemoType = array[0..1024] of AnsiChar;
  TThostFtdcExprSetModeType = AnsiChar;
  TThostFtdcRateInvestorRangeType = AnsiChar;
  TThostFtdcAgentBrokerIDType = array[0..12] of AnsiChar;
  TThostFtdcDRIdentityIDType = Integer;
  TThostFtdcDRIdentityNameType = array[0..64] of AnsiChar;
  TThostFtdcDBLinkIDType = array[0..30] of AnsiChar;
  TThostFtdcSyncDataStatusType = AnsiChar;
  TThostFtdcTradeSourceType = AnsiChar;
  TThostFtdcFlexStatModeType = AnsiChar;
  TThostFtdcByInvestorRangeType = AnsiChar;
  TThostFtdcSRiskRateType = array[0..20] of AnsiChar;
  TThostFtdcSequenceNo12Type = Integer;
  TThostFtdcPropertyInvestorRangeType = AnsiChar;
  TThostFtdcFileStatusType = AnsiChar;
  TThostFtdcFileGenStyleType = AnsiChar;
  TThostFtdcSysOperModeType = AnsiChar;
  TThostFtdcSysOperTypeType = AnsiChar;
  TThostFtdcCSRCDataQueyTypeType = AnsiChar;
  TThostFtdcFreezeStatusType = AnsiChar;
  TThostFtdcStandardStatusType = AnsiChar;
  TThostFtdcCSRCFreezeStatusType = array[0..1] of AnsiChar;
  TThostFtdcRightParamTypeType = AnsiChar;
  TThostFtdcRightTemplateIDType = array[0..8] of AnsiChar;
  TThostFtdcRightTemplateNameType = array[0..60] of AnsiChar;
  TThostFtdcDataStatusType = AnsiChar;
  TThostFtdcAMLCheckStatusType = AnsiChar;
  TThostFtdcAmlDateTypeType = AnsiChar;
  TThostFtdcAmlCheckLevelType = AnsiChar;
  TThostFtdcAmlCheckFlowType = array[0..1] of AnsiChar;
  TThostFtdcDataTypeType = array[0..128] of AnsiChar;
  TThostFtdcExportFileTypeType = AnsiChar;
  TThostFtdcSettleManagerTypeType = AnsiChar;
  TThostFtdcSettleManagerIDType = array[0..32] of AnsiChar;
  TThostFtdcSettleManagerNameType = array[0..128] of AnsiChar;
  TThostFtdcSettleManagerLevelType = AnsiChar;
  TThostFtdcSettleManagerGroupType = AnsiChar;
  TThostFtdcCheckResultMemoType = array[0..1024] of AnsiChar;
  TThostFtdcFunctionUrlType = array[0..1024] of AnsiChar;
  TThostFtdcAuthInfoType = array[0..128] of AnsiChar;
  TThostFtdcAuthCodeType = array[0..16] of AnsiChar;
  TThostFtdcLimitUseTypeType = AnsiChar;
  TThostFtdcDataResourceType = AnsiChar;
  TThostFtdcMarginTypeType = AnsiChar;
  TThostFtdcActiveTypeType = AnsiChar;
  TThostFtdcMarginRateTypeType = AnsiChar;
  TThostFtdcBackUpStatusType = AnsiChar;
  TThostFtdcInitSettlementType = AnsiChar;
  TThostFtdcReportStatusType = AnsiChar;
  TThostFtdcSaveStatusType = AnsiChar;
  TThostFtdcSettArchiveStatusType = AnsiChar;
  TThostFtdcCTPTypeType = AnsiChar;
  TThostFtdcToolIDType = array[0..8] of AnsiChar;
  TThostFtdcToolNameType = array[0..80] of AnsiChar;
  TThostFtdcCloseDealTypeType = AnsiChar;
  TThostFtdcMortgageFundUseRangeType = AnsiChar;
  TThostFtdcCurrencyUnitType = Double;
  TThostFtdcExchangeRateType = Double;
  TThostFtdcSpecProductTypeType = AnsiChar;
  TThostFtdcFundMortgageTypeType = AnsiChar;
  TThostFtdcAccountSettlementParamIDType = AnsiChar;
  TThostFtdcCurrencyNameType = array[0..30] of AnsiChar;
  TThostFtdcCurrencySignType = array[0..3] of AnsiChar;
  TThostFtdcFundMortDirectionType = AnsiChar;
  TThostFtdcBusinessClassType = AnsiChar;
  TThostFtdcSwapSourceTypeType = AnsiChar;
  TThostFtdcCurrExDirectionType = AnsiChar;
  TThostFtdcCurrencySwapStatusType = AnsiChar;
  TThostFtdcCurrExchCertNoType = array[0..12] of AnsiChar;
  TThostFtdcBatchSerialNoType = array[0..20] of AnsiChar;
  TThostFtdcReqFlagType = AnsiChar;
  TThostFtdcResFlagType = AnsiChar;
  TThostFtdcPageControlType = array[0..1] of AnsiChar;
  TThostFtdcRecordCountType = Integer;
  TThostFtdcCurrencySwapMemoType = array[0..100] of AnsiChar;
  TThostFtdcExStatusType = AnsiChar;
  TThostFtdcClientRegionType = AnsiChar;
  TThostFtdcWorkPlaceType = array[0..100] of AnsiChar;
  TThostFtdcBusinessPeriodType = array[0..20] of AnsiChar;

  TThostFtdcUOAIdCardTypeType = array[0..2] of AnsiChar;
  TThostFtdcClientModeType = array[0..2] of AnsiChar;
  TThostFtdcInvestorFullNameType = array[0..100] of AnsiChar;
  TThostFtdcUOABrokerIDType = array[0..10] of AnsiChar;
  TThostFtdcUOAZipCodeType = array[0..10] of AnsiChar;
  TThostFtdcUOAEMailType = array[0..100] of AnsiChar;
  TThostFtdcOldCityType = array[0..40] of AnsiChar;
  TThostFtdcCorporateIdentifiedCardNoType = array[0..100] of AnsiChar;
  TThostFtdcHasBoardType = AnsiChar;
  TThostFtdcStartModeType = AnsiChar;
  TThostFtdcTemplateTypeType = AnsiChar;
  TThostFtdcLoginModeType = AnsiChar;
  TThostFtdcPromptTypeType = AnsiChar;
  TThostFtdcLedgerManageIDType = array[0..50] of AnsiChar;
  TThostFtdcInvestVarietyType = array[0..100] of AnsiChar;
  TThostFtdcBankAccountTypeType = array[0..1] of AnsiChar;
  TThostFtdcLedgerManageBankType = array[0..100] of AnsiChar;
  TThostFtdcCffexDepartmentNameType = array[0..100] of AnsiChar;
  TThostFtdcCffexDepartmentCodeType = array[0..8] of AnsiChar;
  TThostFtdcHasTrusteeType = AnsiChar;
  TThostFtdcCSRCMemo1Type = array[0..40] of AnsiChar;
  TThostFtdcAssetmgrCFullNameType = array[0..100] of AnsiChar;
  TThostFtdcAssetmgrApprovalNOType = array[0..50] of AnsiChar;
  TThostFtdcAssetmgrMgrNameType = array[0..400] of AnsiChar;
  TThostFtdcAmTypeType = AnsiChar;
  TThostFtdcCSRCAmTypeType = array[0..4] of AnsiChar;
  TThostFtdcCSRCFundIOTypeType = AnsiChar;
  TThostFtdcCusAccountTypeType = AnsiChar;
  TThostFtdcCSRCNationalType = array[0..3] of AnsiChar;
  TThostFtdcCSRCSecAgentIDType = array[0..10] of AnsiChar;
  TThostFtdcLanguageTypeType = AnsiChar;
  TThostFtdcAmAccountType = array[0..22] of AnsiChar;
  TThostFtdcAssetmgrClientTypeType = AnsiChar;
  TThostFtdcAssetmgrTypeType = AnsiChar;
  TThostFtdcUOMType = array[0..10] of AnsiChar;
  TThostFtdcSHFEInstLifePhaseType = array[0..2] of AnsiChar;
  TThostFtdcSHFEProductClassType = array[0..10] of AnsiChar;
  TThostFtdcPriceDecimalType = array[0..1] of AnsiChar;
  TThostFtdcInTheMoneyFlagType = array[0..1] of AnsiChar;
  TThostFtdcCheckInstrTypeType = AnsiChar;
  TThostFtdcDeliveryTypeType = AnsiChar;
  TThostFtdcBigMoneyType = Double;
  TThostFtdcMaxMarginSideAlgorithmType = AnsiChar;
  TThostFtdcDAClientTypeType = AnsiChar;
  TThostFtdcCombinInstrIDType = array[0..60] of AnsiChar;
  TThostFtdcCombinSettlePriceType = array[0..60] of AnsiChar;
  TThostFtdcDCEPriorityType = Integer;
  TThostFtdcTradeGroupIDType = Integer;
  TThostFtdcIsCheckPrepaType = Integer;
  TThostFtdcUOAAssetmgrTypeType = AnsiChar;
  TThostFtdcDirectionEnType = AnsiChar;
  TThostFtdcOffsetFlagEnType = AnsiChar;
  TThostFtdcHedgeFlagEnType = AnsiChar;
  TThostFtdcFundIOTypeEnType = AnsiChar;
  TThostFtdcFundTypeEnType = AnsiChar;
  TThostFtdcFundDirectionEnType = AnsiChar;
  TThostFtdcFundMortDirectionEnType = AnsiChar;
  TThostFtdcSwapBusinessTypeType = array[0..2] of AnsiChar;
  TThostFtdcOptionsTypeType = AnsiChar;
  TThostFtdcStrikeModeType = AnsiChar;
  TThostFtdcStrikeTypeType = AnsiChar;
  TThostFtdcApplyTypeType = AnsiChar;
  TThostFtdcGiveUpDataSourceType = AnsiChar;
  TThostFtdcExecOrderSysIDType = array[0..20] of AnsiChar;
  TThostFtdcExecResultType = AnsiChar;
  TThostFtdcStrikeSequenceType = Integer;
  TThostFtdcStrikeTimeType = array[0..12] of AnsiChar;
  TThostFtdcCombinationTypeType = AnsiChar;
  TThostFtdcDceCombinationTypeType = AnsiChar;
  TThostFtdcOptionRoyaltyPriceTypeType = AnsiChar;
  TThostFtdcBalanceAlgorithmType = AnsiChar;
  TThostFtdcActionTypeType = AnsiChar;
  TThostFtdcForQuoteStatusType = AnsiChar;
  TThostFtdcValueMethodType = AnsiChar;
  TThostFtdcExecOrderPositionFlagType = AnsiChar;
  TThostFtdcExecOrderCloseFlagType = AnsiChar;
  TThostFtdcProductTypeType = AnsiChar;
  TThostFtdcCZCEUploadFileNameType = AnsiChar;
  TThostFtdcDCEUploadFileNameType = AnsiChar;
  TThostFtdcSHFEUploadFileNameType = AnsiChar;
  TThostFtdcCFFEXUploadFileNameType = AnsiChar;
  TThostFtdcCombDirectionType = AnsiChar;
  TThostFtdcStrikeOffsetTypeType = AnsiChar;
  TThostFtdcReserveOpenAccStasType = AnsiChar;
  TThostFtdcLoginRemarkType = array[0..35] of AnsiChar;
  TThostFtdcInvestUnitIDType = array[0..16] of AnsiChar;
  TThostFtdcBulletinIDType = Integer;
  TThostFtdcNewsTypeType = array[0..2] of AnsiChar;
  TThostFtdcNewsUrgencyType = AnsiChar;
  TThostFtdcAbstractType = array[0..80] of AnsiChar;
  TThostFtdcComeFromType = array[0..20] of AnsiChar;
  TThostFtdcURLLinkType = array[0..200] of AnsiChar;
  TThostFtdcLongIndividualNameType = array[0..160] of AnsiChar;
  TThostFtdcLongFBEBankAccountNameType = array[0..160] of AnsiChar;
  TThostFtdcDateTimeType = array[0..16] of AnsiChar;
  TThostFtdcWeakPasswordSourceType = AnsiChar;
  TThostFtdcRandomStringType = array[0..16] of AnsiChar;
  TThostFtdcOrderMemoType = array[0..12] of AnsiChar;
  TThostFtdcOptSelfCloseFlagType = AnsiChar;
  TThostFtdcBizTypeType = AnsiChar;
  TThostFtdcAppTypeType = AnsiChar;
  TThostFtdcAppIDType = array[0..32] of AnsiChar;
  TThostFtdcSystemInfoLenType = Integer;
  TThostFtdcAdditionalInfoLenType = Integer;
  TThostFtdcClientSystemInfoType = array[0..272] of AnsiChar;
  TThostFtdcAdditionalInfoType = array[0..260] of AnsiChar;
  TThostFtdcBase64ClientSystemInfoType = array[0..364] of AnsiChar;
  TThostFtdcBase64AdditionalInfoType = array[0..348] of AnsiChar;
  TThostFtdcCurrentAuthMethodType = Integer;
  TThostFtdcCaptchaInfoLenType = Integer;
  TThostFtdcCaptchaInfoType = array[0..2560] of AnsiChar;
  TThostFtdcUserTextSeqType = Integer;
  TThostFtdcHandshakeDataType = array[0..300] of AnsiChar;
  TThostFtdcHandshakeDataLenType = Integer;
  TThostFtdcCryptoKeyVersionType = array[0..30] of AnsiChar;
  TThostFtdcRsaKeyVersionType = Integer;
  TThostFtdcSoftwareProviderIDType = array[0..21] of AnsiChar;
  TThostFtdcCollectTimeType = array[0..20] of AnsiChar;
  TThostFtdcQueryFreqType = Integer;
  TThostFtdcResponseValueType = AnsiChar;
  TThostFtdcOTCTradeTypeType = AnsiChar;
  TThostFtdcMatchTypeType = AnsiChar;
  TThostFtdcOTCTraderIDType = array[0..30] of AnsiChar;
  TThostFtdcRiskValueType = Double;
  TThostFtdcIDBNameType = array[0..99] of AnsiChar;
  TThostFtdcDiscountRatioType = Double;
  TThostFtdcAuthTypeType = AnsiChar;
  TThostFtdcClassTypeType = AnsiChar;
  TThostFtdcTradingTypeType = AnsiChar;
  TThostFtdcProductStatusType = AnsiChar;
  TThostFtdcSyncDeltaStatusType = AnsiChar;
  TThostFtdcActionDirectionType = AnsiChar;
  TThostFtdcOrderCancelAlgType = AnsiChar;
  TThostFtdcSyncDescriptionType = array[0..256] of AnsiChar;
  TThostFtdcCommonIntType = Integer;
  TThostFtdcSysVersionType = array[0..40] of AnsiChar;
  TThostFtdcOpenLimitControlLevelType = AnsiChar;
  TThostFtdcOrderFreqControlLevelType = AnsiChar;
  TThostFtdcEnumBoolType = AnsiChar;
  TThostFtdcTimeRangeType = AnsiChar;
  TThostFtdcDeltaType = Double;
  TThostFtdcSpreadIdType = Integer;
  TThostFtdcPortfolioType = AnsiChar;
  TThostFtdcPortfolioDefIDType = Integer;
  TThostFtdcWithDrawParamIDType = AnsiChar;
  TThostFtdcWithDrawParamValueType = array[0..40] of AnsiChar;
  TThostFtdcInvstTradingRightType = AnsiChar;
  TThostFtdcThostFunctionCodeType = Integer;
  TThostFtdcSPMMDiscountRatioType = Double;
  TThostFtdcSPMMModelDescType = array[0..128] of AnsiChar;
  TThostFtdcSPMMModelIDType = array[0..32] of AnsiChar;
  TThostFtdcSPMMProductIDType = array[0..40] of AnsiChar;
  TThostFtdcInstMarginCalIDType = AnsiChar;
  TThostFtdcProductIDType = array[0..40] of AnsiChar;
  TThostFtdcHedgeRateType = Double;
  TThostFtdcRCAMSPriorityType = Integer;
  TThostFtdcAdjustValueType = Double;
  TThostFtdcRCAMSCombinationTypeType = AnsiChar;
  TThostFtdcRuleIdType = array[0..50] of AnsiChar;
  TThostFtdcPortfTypeType = AnsiChar;
  TThostFtdcInstrumentClassType = AnsiChar;
  TThostFtdcCommodityGroupIDType = Integer;
  TThostFtdcStdPositionType = Double;
  TThostFtdcProdChangeFlagType = AnsiChar;
  TThostFtdcPwdRcdSrcType = AnsiChar;
  TThostFtdcAddrSrvModeType = AnsiChar;
  TThostFtdcAddrVerType = AnsiChar;
  TThostFtdcAddrRemarkType = array[0..160] of AnsiChar;
  TThostFtdcAddrNameType = array[0..64] of AnsiChar;
  TThostFtdcIpAddrType = array[0..128] of AnsiChar;
  TThostFtdcTGSessionQryStatusType = AnsiChar;
  TThostFtdcOffsetTypeType = AnsiChar;
  TThostFtdcSiteType = array[0..50] of AnsiChar;
  TThostFtdcNetOperatorType = array[0..8] of AnsiChar;
  TThostFtdcApplySrcType = AnsiChar;
  TThostFtdcReserveInfoType = array[0..64] of AnsiChar;
  TThostFtdcApplyStatusType = AnsiChar;
  TThostFtdcCmbTypeType = AnsiChar;
  TThostFtdcSMSCodeType = array[0..16] of AnsiChar;
  TThostFtdcSMSContentType = array[0..128] of AnsiChar;
  TThostFtdcSMSPhoneType = array[0..16] of AnsiChar;

const
  VT_Trader_GetSMCertAddr = 0;
  VT_Trader_Release = 1;
  VT_Trader_Init = 2;
  VT_Trader_Join = 3;
  VT_Trader_GetTradingDay = 4;
  VT_Trader_GetFrontInfo = 5;
  VT_Trader_RegisterFront = 6;
  VT_Trader_RegisterNameServer = 7;
  VT_Trader_RegisterFensUserInfo = 8;
  VT_Trader_RegisterSpi = 9;
  VT_Trader_SubscribePrivateTopic = 10;
  VT_Trader_SubscribePublicTopic = 11;
  VT_Trader_ReqAuthenticate = 12;
  VT_Trader_RegisterUserSystemInfo = 13;
  VT_Trader_SubmitUserSystemInfo = 14;
  VT_Trader_RegisterWechatUserSystemInfo = 15;
  VT_Trader_SubmitWechatUserSystemInfo = 16;
  VT_Trader_ReqUserLogin = 17;
  VT_Trader_ReqUserLogout = 18;
  VT_Trader_ReqUserPasswordUpdate = 19;
  VT_Trader_ReqTradingAccountPasswordUpdate = 20;
  VT_Trader_ReqUserAuthMethod = 21;
  VT_Trader_ReqGenUserCaptcha = 22;
  VT_Trader_ReqGenUserText = 23;
  VT_Trader_ReqUserLoginWithCaptcha = 24;
  VT_Trader_ReqUserLoginWithText = 25;
  VT_Trader_ReqUserLoginWithOTP = 26;
  VT_Trader_ReqOrderInsert = 27;
  VT_Trader_ReqParkedOrderInsert = 28;
  VT_Trader_ReqParkedOrderAction = 29;
  VT_Trader_ReqOrderAction = 30;
  VT_Trader_ReqQryMaxOrderVolume = 31;
  VT_Trader_ReqSettlementInfoConfirm = 32;
  VT_Trader_ReqRemoveParkedOrder = 33;
  VT_Trader_ReqRemoveParkedOrderAction = 34;
  VT_Trader_ReqExecOrderInsert = 35;
  VT_Trader_ReqExecOrderAction = 36;
  VT_Trader_ReqForQuoteInsert = 37;
  VT_Trader_ReqQuoteInsert = 38;
  VT_Trader_ReqQuoteAction = 39;
  VT_Trader_ReqBatchOrderAction = 40;
  VT_Trader_ReqOptionSelfCloseInsert = 41;
  VT_Trader_ReqOptionSelfCloseAction = 42;
  VT_Trader_ReqCombActionInsert = 43;
  VT_Trader_ReqQryOrder = 44;
  VT_Trader_ReqQryTrade = 45;
  VT_Trader_ReqQryInvestorPosition = 46;
  VT_Trader_ReqQryTradingAccount = 47;
  VT_Trader_ReqQryInvestor = 48;
  VT_Trader_ReqQryTradingCode = 49;
  VT_Trader_ReqQryInstrumentMarginRate = 50;
  VT_Trader_ReqQryInstrumentCommissionRate = 51;
  VT_Trader_ReqQryUserSession = 52;
  VT_Trader_ReqQryExchange = 53;
  VT_Trader_ReqQryProduct = 54;
  VT_Trader_ReqQryInstrument = 55;
  VT_Trader_ReqQryDepthMarketData = 56;
  VT_Trader_ReqQryTraderOffer = 57;
  VT_Trader_ReqQrySettlementInfo = 58;
  VT_Trader_ReqQryTransferBank = 59;
  VT_Trader_ReqQryInvestorPositionDetail = 60;
  VT_Trader_ReqQryNotice = 61;
  VT_Trader_ReqQrySettlementInfoConfirm = 62;
  VT_Trader_ReqQryInvestorPositionCombineDetail = 63;
  VT_Trader_ReqQryCFMMCTradingAccountKey = 64;
  VT_Trader_ReqQryEWarrantOffset = 65;
  VT_Trader_ReqQryInvestorProductGroupMargin = 66;
  VT_Trader_ReqQryExchangeMarginRate = 67;
  VT_Trader_ReqQryExchangeMarginRateAdjust = 68;
  VT_Trader_ReqQryExchangeRate = 69;
  VT_Trader_ReqQrySecAgentACIDMap = 70;
  VT_Trader_ReqQryProductExchRate = 71;
  VT_Trader_ReqQryProductGroup = 72;
  VT_Trader_ReqQryMMInstrumentCommissionRate = 73;
  VT_Trader_ReqQryMMOptionInstrCommRate = 74;
  VT_Trader_ReqQryInstrumentOrderCommRate = 75;
  VT_Trader_ReqQrySecAgentTradingAccount = 76;
  VT_Trader_ReqQrySecAgentCheckMode = 77;
  VT_Trader_ReqQrySecAgentTradeInfo = 78;
  VT_Trader_ReqQryOptionInstrTradeCost = 79;
  VT_Trader_ReqQryOptionInstrCommRate = 80;
  VT_Trader_ReqQryExecOrder = 81;
  VT_Trader_ReqQryForQuote = 82;
  VT_Trader_ReqQryQuote = 83;
  VT_Trader_ReqQryOptionSelfClose = 84;
  VT_Trader_ReqQryInvestUnit = 85;
  VT_Trader_ReqQryCombInstrumentGuard = 86;
  VT_Trader_ReqQryCombAction = 87;
  VT_Trader_ReqQryTransferSerial = 88;
  VT_Trader_ReqQryAccountregister = 89;
  VT_Trader_ReqQryContractBank = 90;
  VT_Trader_ReqQryParkedOrder = 91;
  VT_Trader_ReqQryParkedOrderAction = 92;
  VT_Trader_ReqQryTradingNotice = 93;
  VT_Trader_ReqQryBrokerTradingParams = 94;
  VT_Trader_ReqQryBrokerTradingAlgos = 95;
  VT_Trader_ReqQueryCFMMCTradingAccountToken = 96;
  VT_Trader_ReqFromBankToFutureByFuture = 97;
  VT_Trader_ReqFromFutureToBankByFuture = 98;
  VT_Trader_ReqQueryBankAccountMoneyByFuture = 99;
  VT_Trader_ReqQryClassifiedInstrument = 100;
  VT_Trader_ReqQryCombPromotionParam = 101;
  VT_Trader_ReqUserLoginSM = 102;
  VT_Trader_ReqQryRiskSettleInvstPosition = 103;
  VT_Trader_ReqQryRiskSettleProductStatus = 104;
  VT_Trader_ReqQrySPBMFutureParameter = 105;
  VT_Trader_ReqQrySPBMOptionParameter = 106;
  VT_Trader_ReqQrySPBMIntraParameter = 107;
  VT_Trader_ReqQrySPBMInterParameter = 108;
  VT_Trader_ReqQrySPBMPortfDefinition = 109;
  VT_Trader_ReqQrySPBMInvestorPortfDef = 110;
  VT_Trader_ReqQryInvestorPortfMarginRatio = 111;
  VT_Trader_ReqQryInvestorProdSPBMDetail = 112;
  VT_Trader_ReqQryInvestorCommoditySPMMMargin = 113;
  VT_Trader_ReqQryInvestorCommodityGroupSPMMMargin = 114;
  VT_Trader_ReqQrySPMMInstParam = 115;
  VT_Trader_ReqQrySPMMProductParam = 116;
  VT_Trader_ReqQrySPBMAddOnInterParameter = 117;
  VT_Trader_ReqQryRCAMSCombProductInfo = 118;
  VT_Trader_ReqQryRCAMSInstrParameter = 119;
  VT_Trader_ReqQryRCAMSIntraParameter = 120;
  VT_Trader_ReqQryRCAMSInterParameter = 121;
  VT_Trader_ReqQryRCAMSShortOptAdjustParam = 122;
  VT_Trader_ReqQryRCAMSInvestorCombPosition = 123;
  VT_Trader_ReqQryInvestorProdRCAMSMargin = 124;
  VT_Trader_ReqQryRULEInstrParameter = 125;
  VT_Trader_ReqQryRULEIntraParameter = 126;
  VT_Trader_ReqQryRULEInterParameter = 127;
  VT_Trader_ReqQryInvestorProdRULEMargin = 128;
  VT_Trader_ReqQryInvestorPortfSetting = 129;
  VT_Trader_ReqQryInvestorInfoCommRec = 130;
  VT_Trader_ReqQryCombLeg = 131;
  VT_Trader_ReqOffsetSetting = 132;
  VT_Trader_ReqCancelOffsetSetting = 133;
  VT_Trader_ReqQryOffsetSetting = 134;
  VT_Trader_ReqGenSMSCode = 135;
  VT_Trader_ReqSpdApply = 136;
  VT_Trader_ReqSpdApplyAction = 137;
  VT_Trader_ReqQrySpdApply = 138;
  VT_Trader_ReqHedgeCfm = 139;
  VT_Trader_ReqHedgeCfmAction = 140;
  VT_Trader_ReqQryHedgeCfm = 141;
  VT_TraderSpi_OnFrontConnected = 0;
  VT_TraderSpi_OnFrontDisconnected = 1;
  VT_TraderSpi_OnHeartBeatWarning = 2;
  VT_TraderSpi_OnRspAuthenticate = 3;
  VT_TraderSpi_OnRtnPrivateSeqNo = 4;
  VT_TraderSpi_OnRspUserLogin = 5;
  VT_TraderSpi_OnRspUserLogout = 6;
  VT_TraderSpi_OnRspUserPasswordUpdate = 7;
  VT_TraderSpi_OnRspTradingAccountPasswordUpdate = 8;
  VT_TraderSpi_OnRspUserAuthMethod = 9;
  VT_TraderSpi_OnRspGenUserCaptcha = 10;
  VT_TraderSpi_OnRspGenUserText = 11;
  VT_TraderSpi_OnRspOrderInsert = 12;
  VT_TraderSpi_OnRspParkedOrderInsert = 13;
  VT_TraderSpi_OnRspParkedOrderAction = 14;
  VT_TraderSpi_OnRspOrderAction = 15;
  VT_TraderSpi_OnRspQryMaxOrderVolume = 16;
  VT_TraderSpi_OnRspSettlementInfoConfirm = 17;
  VT_TraderSpi_OnRspRemoveParkedOrder = 18;
  VT_TraderSpi_OnRspRemoveParkedOrderAction = 19;
  VT_TraderSpi_OnRspExecOrderInsert = 20;
  VT_TraderSpi_OnRspExecOrderAction = 21;
  VT_TraderSpi_OnRspForQuoteInsert = 22;
  VT_TraderSpi_OnRspQuoteInsert = 23;
  VT_TraderSpi_OnRspQuoteAction = 24;
  VT_TraderSpi_OnRspBatchOrderAction = 25;
  VT_TraderSpi_OnRspOptionSelfCloseInsert = 26;
  VT_TraderSpi_OnRspOptionSelfCloseAction = 27;
  VT_TraderSpi_OnRspCombActionInsert = 28;
  VT_TraderSpi_OnRspQryOrder = 29;
  VT_TraderSpi_OnRspQryTrade = 30;
  VT_TraderSpi_OnRspQryInvestorPosition = 31;
  VT_TraderSpi_OnRspQryTradingAccount = 32;
  VT_TraderSpi_OnRspQryInvestor = 33;
  VT_TraderSpi_OnRspQryTradingCode = 34;
  VT_TraderSpi_OnRspQryInstrumentMarginRate = 35;
  VT_TraderSpi_OnRspQryInstrumentCommissionRate = 36;
  VT_TraderSpi_OnRspQryUserSession = 37;
  VT_TraderSpi_OnRspQryExchange = 38;
  VT_TraderSpi_OnRspQryProduct = 39;
  VT_TraderSpi_OnRspQryInstrument = 40;
  VT_TraderSpi_OnRspQryDepthMarketData = 41;
  VT_TraderSpi_OnRspQryTraderOffer = 42;
  VT_TraderSpi_OnRspQrySettlementInfo = 43;
  VT_TraderSpi_OnRspQryTransferBank = 44;
  VT_TraderSpi_OnRspQryInvestorPositionDetail = 45;
  VT_TraderSpi_OnRspQryNotice = 46;
  VT_TraderSpi_OnRspQrySettlementInfoConfirm = 47;
  VT_TraderSpi_OnRspQryInvestorPositionCombineDetail = 48;
  VT_TraderSpi_OnRspQryCFMMCTradingAccountKey = 49;
  VT_TraderSpi_OnRspQryEWarrantOffset = 50;
  VT_TraderSpi_OnRspQryInvestorProductGroupMargin = 51;
  VT_TraderSpi_OnRspQryExchangeMarginRate = 52;
  VT_TraderSpi_OnRspQryExchangeMarginRateAdjust = 53;
  VT_TraderSpi_OnRspQryExchangeRate = 54;
  VT_TraderSpi_OnRspQrySecAgentACIDMap = 55;
  VT_TraderSpi_OnRspQryProductExchRate = 56;
  VT_TraderSpi_OnRspQryProductGroup = 57;
  VT_TraderSpi_OnRspQryMMInstrumentCommissionRate = 58;
  VT_TraderSpi_OnRspQryMMOptionInstrCommRate = 59;
  VT_TraderSpi_OnRspQryInstrumentOrderCommRate = 60;
  VT_TraderSpi_OnRspQrySecAgentTradingAccount = 61;
  VT_TraderSpi_OnRspQrySecAgentCheckMode = 62;
  VT_TraderSpi_OnRspQrySecAgentTradeInfo = 63;
  VT_TraderSpi_OnRspQryOptionInstrTradeCost = 64;
  VT_TraderSpi_OnRspQryOptionInstrCommRate = 65;
  VT_TraderSpi_OnRspQryExecOrder = 66;
  VT_TraderSpi_OnRspQryForQuote = 67;
  VT_TraderSpi_OnRspQryQuote = 68;
  VT_TraderSpi_OnRspQryOptionSelfClose = 69;
  VT_TraderSpi_OnRspQryInvestUnit = 70;
  VT_TraderSpi_OnRspQryCombInstrumentGuard = 71;
  VT_TraderSpi_OnRspQryCombAction = 72;
  VT_TraderSpi_OnRspQryTransferSerial = 73;
  VT_TraderSpi_OnRspQryAccountregister = 74;
  VT_TraderSpi_OnRspError = 75;
  VT_TraderSpi_OnRtnOrder = 76;
  VT_TraderSpi_OnRtnTrade = 77;
  VT_TraderSpi_OnErrRtnOrderInsert = 78;
  VT_TraderSpi_OnErrRtnOrderAction = 79;
  VT_TraderSpi_OnRtnInstrumentStatus = 80;
  VT_TraderSpi_OnRtnBulletin = 81;
  VT_TraderSpi_OnRtnTradingNotice = 82;
  VT_TraderSpi_OnRtnErrorConditionalOrder = 83;
  VT_TraderSpi_OnRtnExecOrder = 84;
  VT_TraderSpi_OnErrRtnExecOrderInsert = 85;
  VT_TraderSpi_OnErrRtnExecOrderAction = 86;
  VT_TraderSpi_OnErrRtnForQuoteInsert = 87;
  VT_TraderSpi_OnRtnQuote = 88;
  VT_TraderSpi_OnErrRtnQuoteInsert = 89;
  VT_TraderSpi_OnErrRtnQuoteAction = 90;
  VT_TraderSpi_OnRtnForQuoteRsp = 91;
  VT_TraderSpi_OnRtnCFMMCTradingAccountToken = 92;
  VT_TraderSpi_OnErrRtnBatchOrderAction = 93;
  VT_TraderSpi_OnRtnOptionSelfClose = 94;
  VT_TraderSpi_OnErrRtnOptionSelfCloseInsert = 95;
  VT_TraderSpi_OnErrRtnOptionSelfCloseAction = 96;
  VT_TraderSpi_OnRtnCombAction = 97;
  VT_TraderSpi_OnErrRtnCombActionInsert = 98;
  VT_TraderSpi_OnRspQryContractBank = 99;
  VT_TraderSpi_OnRspQryParkedOrder = 100;
  VT_TraderSpi_OnRspQryParkedOrderAction = 101;
  VT_TraderSpi_OnRspQryTradingNotice = 102;
  VT_TraderSpi_OnRspQryBrokerTradingParams = 103;
  VT_TraderSpi_OnRspQryBrokerTradingAlgos = 104;
  VT_TraderSpi_OnRspQueryCFMMCTradingAccountToken = 105;
  VT_TraderSpi_OnRtnFromBankToFutureByBank = 106;
  VT_TraderSpi_OnRtnFromFutureToBankByBank = 107;
  VT_TraderSpi_OnRtnRepealFromBankToFutureByBank = 108;
  VT_TraderSpi_OnRtnRepealFromFutureToBankByBank = 109;
  VT_TraderSpi_OnRtnFromBankToFutureByFuture = 110;
  VT_TraderSpi_OnRtnFromFutureToBankByFuture = 111;
  VT_TraderSpi_OnRtnRepealFromBankToFutureByFutureManual = 112;
  VT_TraderSpi_OnRtnRepealFromFutureToBankByFutureManual = 113;
  VT_TraderSpi_OnRtnQueryBankBalanceByFuture = 114;
  VT_TraderSpi_OnErrRtnBankToFutureByFuture = 115;
  VT_TraderSpi_OnErrRtnFutureToBankByFuture = 116;
  VT_TraderSpi_OnErrRtnRepealBankToFutureByFutureManual = 117;
  VT_TraderSpi_OnErrRtnRepealFutureToBankByFutureManual = 118;
  VT_TraderSpi_OnErrRtnQueryBankBalanceByFuture = 119;
  VT_TraderSpi_OnRtnRepealFromBankToFutureByFuture = 120;
  VT_TraderSpi_OnRtnRepealFromFutureToBankByFuture = 121;
  VT_TraderSpi_OnRspFromBankToFutureByFuture = 122;
  VT_TraderSpi_OnRspFromFutureToBankByFuture = 123;
  VT_TraderSpi_OnRspQueryBankAccountMoneyByFuture = 124;
  VT_TraderSpi_OnRtnOpenAccountByBank = 125;
  VT_TraderSpi_OnRtnCancelAccountByBank = 126;
  VT_TraderSpi_OnRtnChangeAccountByBank = 127;
  VT_TraderSpi_OnRspQryClassifiedInstrument = 128;
  VT_TraderSpi_OnRspQryCombPromotionParam = 129;
  VT_TraderSpi_OnRspQryRiskSettleInvstPosition = 130;
  VT_TraderSpi_OnRspQryRiskSettleProductStatus = 131;
  VT_TraderSpi_OnRspQrySPBMFutureParameter = 132;
  VT_TraderSpi_OnRspQrySPBMOptionParameter = 133;
  VT_TraderSpi_OnRspQrySPBMIntraParameter = 134;
  VT_TraderSpi_OnRspQrySPBMInterParameter = 135;
  VT_TraderSpi_OnRspQrySPBMPortfDefinition = 136;
  VT_TraderSpi_OnRspQrySPBMInvestorPortfDef = 137;
  VT_TraderSpi_OnRspQryInvestorPortfMarginRatio = 138;
  VT_TraderSpi_OnRspQryInvestorProdSPBMDetail = 139;
  VT_TraderSpi_OnRspQryInvestorCommoditySPMMMargin = 140;
  VT_TraderSpi_OnRspQryInvestorCommodityGroupSPMMMargin = 141;
  VT_TraderSpi_OnRspQrySPMMInstParam = 142;
  VT_TraderSpi_OnRspQrySPMMProductParam = 143;
  VT_TraderSpi_OnRspQrySPBMAddOnInterParameter = 144;
  VT_TraderSpi_OnRspQryRCAMSCombProductInfo = 145;
  VT_TraderSpi_OnRspQryRCAMSInstrParameter = 146;
  VT_TraderSpi_OnRspQryRCAMSIntraParameter = 147;
  VT_TraderSpi_OnRspQryRCAMSInterParameter = 148;
  VT_TraderSpi_OnRspQryRCAMSShortOptAdjustParam = 149;
  VT_TraderSpi_OnRspQryRCAMSInvestorCombPosition = 150;
  VT_TraderSpi_OnRspQryInvestorProdRCAMSMargin = 151;
  VT_TraderSpi_OnRspQryRULEInstrParameter = 152;
  VT_TraderSpi_OnRspQryRULEIntraParameter = 153;
  VT_TraderSpi_OnRspQryRULEInterParameter = 154;
  VT_TraderSpi_OnRspQryInvestorProdRULEMargin = 155;
  VT_TraderSpi_OnRspQryInvestorPortfSetting = 156;
  VT_TraderSpi_OnRspQryInvestorInfoCommRec = 157;
  VT_TraderSpi_OnRspQryCombLeg = 158;
  VT_TraderSpi_OnRspOffsetSetting = 159;
  VT_TraderSpi_OnRspCancelOffsetSetting = 160;
  VT_TraderSpi_OnRtnOffsetSetting = 161;
  VT_TraderSpi_OnErrRtnOffsetSetting = 162;
  VT_TraderSpi_OnErrRtnCancelOffsetSetting = 163;
  VT_TraderSpi_OnRspQryOffsetSetting = 164;
  VT_TraderSpi_OnRspGenSMSCode = 165;
  VT_TraderSpi_OnRspSpdApply = 166;
  VT_TraderSpi_OnRspSpdApplyAction = 167;
  VT_TraderSpi_OnRspQrySpdApply = 168;
  VT_TraderSpi_OnRtnSpdApply = 169;
  VT_TraderSpi_OnErrRtnSpdApply = 170;
  VT_TraderSpi_OnErrRtnSpdApplyAction = 171;
  VT_TraderSpi_OnRspHedgeCfm = 172;
  VT_TraderSpi_OnRspHedgeCfmAction = 173;
  VT_TraderSpi_OnRspQryHedgeCfm = 174;
  VT_TraderSpi_OnRtnHedgeCfm = 175;
  VT_TraderSpi_OnErrRtnHedgeCfm = 176;
  VT_TraderSpi_OnErrRtnHedgeCfmAction = 177;
  VT_MdApi_Release = 0;
  VT_MdApi_Init = 1;
  VT_MdApi_Join = 2;
  VT_MdApi_GetTradingDay = 3;
  VT_MdApi_RegisterFront = 4;
  VT_MdApi_RegisterNameServer = 5;
  VT_MdApi_RegisterFensUserInfo = 6;
  VT_MdApi_RegisterSpi = 7;
  VT_MdApi_SubscribeMarketData = 8;
  VT_MdApi_UnSubscribeMarketData = 9;
  VT_MdApi_SubscribeForQuoteRsp = 10;
  VT_MdApi_UnSubscribeForQuoteRsp = 11;
  VT_MdApi_ReqUserLogin = 12;
  VT_MdApi_ReqUserLogout = 13;
  VT_MdApi_ReqQryMulticastInstrument = 14;
  VT_MdSpi_OnFrontConnected = 0;
  VT_MdSpi_OnFrontDisconnected = 1;
  VT_MdSpi_OnHeartBeatWarning = 2;
  VT_MdSpi_OnRspUserLogin = 3;
  VT_MdSpi_OnRspUserLogout = 4;
  VT_MdSpi_OnRspQryMulticastInstrument = 5;
  VT_MdSpi_OnRspError = 6;
  VT_MdSpi_OnRspSubMarketData = 7;
  VT_MdSpi_OnRspUnSubMarketData = 8;
  VT_MdSpi_OnRspSubForQuoteRsp = 9;
  VT_MdSpi_OnRspUnSubForQuoteRsp = 10;
  VT_MdSpi_OnRtnDepthMarketData = 11;
  VT_MdSpi_OnRtnForQuoteRsp = 12;

type
  PThostFtdcDisseminationField = ^TThostFtdcDisseminationField;
  TThostFtdcDisseminationField = record
    SequenceSeries: TThostFtdcSequenceSeriesType;
    SequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcDisseminationField) <> 8}{$MESSAGE Error 'struct TThostFtdcDisseminationField size mismatch: expect 8'}{$IFEND}

  PThostFtdcReqUserLoginField = ^TThostFtdcReqUserLoginField;
  TThostFtdcReqUserLoginField = record
    TradingDay: TThostFtdcDateType;
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    Password: TThostFtdcPasswordType;
    UserProductInfo: TThostFtdcProductInfoType;
    InterfaceProductInfo: TThostFtdcProductInfoType;
    ProtocolInfo: TThostFtdcProtocolInfoType;
    MacAddress: TThostFtdcMacAddressType;
    OneTimePassword: TThostFtdcPasswordType;
    reserve1: TThostFtdcOldIPAddressType;
    LoginRemark: TThostFtdcLoginRemarkType;
    ClientIPPort: TThostFtdcIPPortType;
    ClientIPAddress: TThostFtdcIPAddressType;
    SMSCode: TThostFtdcSMSCodeType;
  end;
  {$IF SizeOf(TThostFtdcReqUserLoginField) <> 280}{$MESSAGE Error 'struct TThostFtdcReqUserLoginField size mismatch: expect 280'}{$IFEND}

  PThostFtdcRspUserLoginField = ^TThostFtdcRspUserLoginField;
  TThostFtdcRspUserLoginField = record
    TradingDay: TThostFtdcDateType;
    LoginTime: TThostFtdcTimeType;
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    SystemName: TThostFtdcSystemNameType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    MaxOrderRef: TThostFtdcOrderRefType;
    SHFETime: TThostFtdcTimeType;
    DCETime: TThostFtdcTimeType;
    CZCETime: TThostFtdcTimeType;
    FFEXTime: TThostFtdcTimeType;
    INETime: TThostFtdcTimeType;
    SysVersion: TThostFtdcSysVersionType;
    GFEXTime: TThostFtdcTimeType;
    LoginDRIdentityID: TThostFtdcDRIdentityIDType;
    UserDRIdentityID: TThostFtdcDRIdentityIDType;
    LastLoginTime: TThostFtdcDateTimeType;
    ReserveInfo: TThostFtdcReserveInfoType;
  end;
  {$IF SizeOf(TThostFtdcRspUserLoginField) <> 296}{$MESSAGE Error 'struct TThostFtdcRspUserLoginField size mismatch: expect 296'}{$IFEND}

  PThostFtdcUserLogoutField = ^TThostFtdcUserLogoutField;
  TThostFtdcUserLogoutField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
  end;
  {$IF SizeOf(TThostFtdcUserLogoutField) <> 27}{$MESSAGE Error 'struct TThostFtdcUserLogoutField size mismatch: expect 27'}{$IFEND}

  PThostFtdcForceUserLogoutField = ^TThostFtdcForceUserLogoutField;
  TThostFtdcForceUserLogoutField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
  end;
  {$IF SizeOf(TThostFtdcForceUserLogoutField) <> 27}{$MESSAGE Error 'struct TThostFtdcForceUserLogoutField size mismatch: expect 27'}{$IFEND}

  PThostFtdcReqAuthenticateField = ^TThostFtdcReqAuthenticateField;
  TThostFtdcReqAuthenticateField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    UserProductInfo: TThostFtdcProductInfoType;
    AuthCode: TThostFtdcAuthCodeType;
    AppID: TThostFtdcAppIDType;
  end;
  {$IF SizeOf(TThostFtdcReqAuthenticateField) <> 88}{$MESSAGE Error 'struct TThostFtdcReqAuthenticateField size mismatch: expect 88'}{$IFEND}

  PThostFtdcRspAuthenticateField = ^TThostFtdcRspAuthenticateField;
  TThostFtdcRspAuthenticateField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    UserProductInfo: TThostFtdcProductInfoType;
    AppID: TThostFtdcAppIDType;
    AppType: TThostFtdcAppTypeType;
  end;
  {$IF SizeOf(TThostFtdcRspAuthenticateField) <> 72}{$MESSAGE Error 'struct TThostFtdcRspAuthenticateField size mismatch: expect 72'}{$IFEND}

  PThostFtdcAuthenticationInfoField = ^TThostFtdcAuthenticationInfoField;
  TThostFtdcAuthenticationInfoField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    UserProductInfo: TThostFtdcProductInfoType;
    AuthInfo: TThostFtdcAuthInfoType;
    IsResult: TThostFtdcBoolType;
    AppID: TThostFtdcAppIDType;
    AppType: TThostFtdcAppTypeType;
    reserve1: TThostFtdcOldIPAddressType;
    ClientIPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcAuthenticationInfoField) <> 256}{$MESSAGE Error 'struct TThostFtdcAuthenticationInfoField size mismatch: expect 256'}{$IFEND}

  PThostFtdcRspUserLogin2Field = ^TThostFtdcRspUserLogin2Field;
  TThostFtdcRspUserLogin2Field = record
    TradingDay: TThostFtdcDateType;
    LoginTime: TThostFtdcTimeType;
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    SystemName: TThostFtdcSystemNameType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    MaxOrderRef: TThostFtdcOrderRefType;
    SHFETime: TThostFtdcTimeType;
    DCETime: TThostFtdcTimeType;
    CZCETime: TThostFtdcTimeType;
    FFEXTime: TThostFtdcTimeType;
    INETime: TThostFtdcTimeType;
    RandomString: TThostFtdcRandomStringType;
  end;
  {$IF SizeOf(TThostFtdcRspUserLogin2Field) <> 172}{$MESSAGE Error 'struct TThostFtdcRspUserLogin2Field size mismatch: expect 172'}{$IFEND}

  PThostFtdcTransferHeaderField = ^TThostFtdcTransferHeaderField;
  TThostFtdcTransferHeaderField = record
    Version: TThostFtdcVersionType;
    TradeCode: TThostFtdcTradeCodeType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    TradeSerial: TThostFtdcTradeSerialType;
    FutureID: TThostFtdcFutureIDType;
    BankID: TThostFtdcBankIDType;
    BankBrchID: TThostFtdcBankBrchIDType;
    OperNo: TThostFtdcOperNoType;
    DeviceID: TThostFtdcDeviceIDType;
    RecordNum: TThostFtdcRecordNumType;
    SessionID: TThostFtdcSessionIDType;
    RequestID: TThostFtdcRequestIDType;
  end;
  {$IF SizeOf(TThostFtdcTransferHeaderField) <> 96}{$MESSAGE Error 'struct TThostFtdcTransferHeaderField size mismatch: expect 96'}{$IFEND}

  PThostFtdcTransferBankToFutureReqField = ^TThostFtdcTransferBankToFutureReqField;
  TThostFtdcTransferBankToFutureReqField = record
    FutureAccount: TThostFtdcAccountIDType;
    FuturePwdFlag: TThostFtdcFuturePwdFlagType;
    FutureAccPwd: TThostFtdcFutureAccPwdType;
    TradeAmt: TThostFtdcMoneyType;
    CustFee: TThostFtdcMoneyType;
    CurrencyCode: TThostFtdcCurrencyCodeType;
  end;
  {$IF SizeOf(TThostFtdcTransferBankToFutureReqField) <> 56}{$MESSAGE Error 'struct TThostFtdcTransferBankToFutureReqField size mismatch: expect 56'}{$IFEND}

  PThostFtdcTransferBankToFutureRspField = ^TThostFtdcTransferBankToFutureRspField;
  TThostFtdcTransferBankToFutureRspField = record
    RetCode: TThostFtdcRetCodeType;
    RetInfo: TThostFtdcRetInfoType;
    FutureAccount: TThostFtdcAccountIDType;
    TradeAmt: TThostFtdcMoneyType;
    CustFee: TThostFtdcMoneyType;
    CurrencyCode: TThostFtdcCurrencyCodeType;
  end;
  {$IF SizeOf(TThostFtdcTransferBankToFutureRspField) <> 176}{$MESSAGE Error 'struct TThostFtdcTransferBankToFutureRspField size mismatch: expect 176'}{$IFEND}

  PThostFtdcTransferFutureToBankReqField = ^TThostFtdcTransferFutureToBankReqField;
  TThostFtdcTransferFutureToBankReqField = record
    FutureAccount: TThostFtdcAccountIDType;
    FuturePwdFlag: TThostFtdcFuturePwdFlagType;
    FutureAccPwd: TThostFtdcFutureAccPwdType;
    TradeAmt: TThostFtdcMoneyType;
    CustFee: TThostFtdcMoneyType;
    CurrencyCode: TThostFtdcCurrencyCodeType;
  end;
  {$IF SizeOf(TThostFtdcTransferFutureToBankReqField) <> 56}{$MESSAGE Error 'struct TThostFtdcTransferFutureToBankReqField size mismatch: expect 56'}{$IFEND}

  PThostFtdcTransferFutureToBankRspField = ^TThostFtdcTransferFutureToBankRspField;
  TThostFtdcTransferFutureToBankRspField = record
    RetCode: TThostFtdcRetCodeType;
    RetInfo: TThostFtdcRetInfoType;
    FutureAccount: TThostFtdcAccountIDType;
    TradeAmt: TThostFtdcMoneyType;
    CustFee: TThostFtdcMoneyType;
    CurrencyCode: TThostFtdcCurrencyCodeType;
  end;
  {$IF SizeOf(TThostFtdcTransferFutureToBankRspField) <> 176}{$MESSAGE Error 'struct TThostFtdcTransferFutureToBankRspField size mismatch: expect 176'}{$IFEND}

  PThostFtdcTransferQryBankReqField = ^TThostFtdcTransferQryBankReqField;
  TThostFtdcTransferQryBankReqField = record
    FutureAccount: TThostFtdcAccountIDType;
    FuturePwdFlag: TThostFtdcFuturePwdFlagType;
    FutureAccPwd: TThostFtdcFutureAccPwdType;
    CurrencyCode: TThostFtdcCurrencyCodeType;
  end;
  {$IF SizeOf(TThostFtdcTransferQryBankReqField) <> 35}{$MESSAGE Error 'struct TThostFtdcTransferQryBankReqField size mismatch: expect 35'}{$IFEND}

  PThostFtdcTransferQryBankRspField = ^TThostFtdcTransferQryBankRspField;
  TThostFtdcTransferQryBankRspField = record
    RetCode: TThostFtdcRetCodeType;
    RetInfo: TThostFtdcRetInfoType;
    FutureAccount: TThostFtdcAccountIDType;
    TradeAmt: TThostFtdcMoneyType;
    UseAmt: TThostFtdcMoneyType;
    FetchAmt: TThostFtdcMoneyType;
    CurrencyCode: TThostFtdcCurrencyCodeType;
  end;
  {$IF SizeOf(TThostFtdcTransferQryBankRspField) <> 184}{$MESSAGE Error 'struct TThostFtdcTransferQryBankRspField size mismatch: expect 184'}{$IFEND}

  PThostFtdcTransferQryDetailReqField = ^TThostFtdcTransferQryDetailReqField;
  TThostFtdcTransferQryDetailReqField = record
    FutureAccount: TThostFtdcAccountIDType;
  end;
  {$IF SizeOf(TThostFtdcTransferQryDetailReqField) <> 13}{$MESSAGE Error 'struct TThostFtdcTransferQryDetailReqField size mismatch: expect 13'}{$IFEND}

  PThostFtdcTransferQryDetailRspField = ^TThostFtdcTransferQryDetailRspField;
  TThostFtdcTransferQryDetailRspField = record
    TradeDate: TThostFtdcDateType;
    TradeTime: TThostFtdcTradeTimeType;
    TradeCode: TThostFtdcTradeCodeType;
    FutureSerial: TThostFtdcTradeSerialNoType;
    FutureID: TThostFtdcFutureIDType;
    FutureAccount: TThostFtdcFutureAccountType;
    BankSerial: TThostFtdcTradeSerialNoType;
    BankID: TThostFtdcBankIDType;
    BankBrchID: TThostFtdcBankBrchIDType;
    BankAccount: TThostFtdcBankAccountType;
    CertCode: TThostFtdcCertCodeType;
    CurrencyCode: TThostFtdcCurrencyCodeType;
    TxAmount: TThostFtdcMoneyType;
    Flag: TThostFtdcTransferValidFlagType;
  end;
  {$IF SizeOf(TThostFtdcTransferQryDetailRspField) <> 168}{$MESSAGE Error 'struct TThostFtdcTransferQryDetailRspField size mismatch: expect 168'}{$IFEND}

  PThostFtdcRspInfoField = ^TThostFtdcRspInfoField;
  TThostFtdcRspInfoField = record
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
  end;
  {$IF SizeOf(TThostFtdcRspInfoField) <> 88}{$MESSAGE Error 'struct TThostFtdcRspInfoField size mismatch: expect 88'}{$IFEND}

  PThostFtdcExchangeField = ^TThostFtdcExchangeField;
  TThostFtdcExchangeField = record
    ExchangeID: TThostFtdcExchangeIDType;
    ExchangeName: TThostFtdcExchangeNameType;
    ExchangeProperty: TThostFtdcExchangePropertyType;
  end;
  {$IF SizeOf(TThostFtdcExchangeField) <> 71}{$MESSAGE Error 'struct TThostFtdcExchangeField size mismatch: expect 71'}{$IFEND}

  PThostFtdcProductField = ^TThostFtdcProductField;
  TThostFtdcProductField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    ProductName: TThostFtdcProductNameType;
    ExchangeID: TThostFtdcExchangeIDType;
    ProductClass: TThostFtdcProductClassType;
    VolumeMultiple: TThostFtdcVolumeMultipleType;
    PriceTick: TThostFtdcPriceType;
    MaxMarketOrderVolume: TThostFtdcVolumeType;
    MinMarketOrderVolume: TThostFtdcVolumeType;
    MaxLimitOrderVolume: TThostFtdcVolumeType;
    MinLimitOrderVolume: TThostFtdcVolumeType;
    PositionType: TThostFtdcPositionTypeType;
    PositionDateType: TThostFtdcPositionDateTypeType;
    CloseDealType: TThostFtdcCloseDealTypeType;
    TradeCurrencyID: TThostFtdcCurrencyIDType;
    MortgageFundUseRange: TThostFtdcMortgageFundUseRangeType;
    reserve2: TThostFtdcOldInstrumentIDType;
    UnderlyingMultiple: TThostFtdcUnderlyingMultipleType;
    ProductID: TThostFtdcInstrumentIDType;
    ExchangeProductID: TThostFtdcInstrumentIDType;
    OpenLimitControlLevel: TThostFtdcOpenLimitControlLevelType;
    OrderFreqControlLevel: TThostFtdcOrderFreqControlLevelType;
  end;
  {$IF SizeOf(TThostFtdcProductField) <> 312}{$MESSAGE Error 'struct TThostFtdcProductField size mismatch: expect 312'}{$IFEND}

  PThostFtdcInstrumentField = ^TThostFtdcInstrumentField;
  TThostFtdcInstrumentField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    InstrumentName: TThostFtdcInstrumentNameType;
    reserve2: TThostFtdcOldExchangeInstIDType;
    reserve3: TThostFtdcOldInstrumentIDType;
    ProductClass: TThostFtdcProductClassType;
    DeliveryYear: TThostFtdcYearType;
    DeliveryMonth: TThostFtdcMonthType;
    MaxMarketOrderVolume: TThostFtdcVolumeType;
    MinMarketOrderVolume: TThostFtdcVolumeType;
    MaxLimitOrderVolume: TThostFtdcVolumeType;
    MinLimitOrderVolume: TThostFtdcVolumeType;
    VolumeMultiple: TThostFtdcVolumeMultipleType;
    PriceTick: TThostFtdcPriceType;
    CreateDate: TThostFtdcDateType;
    OpenDate: TThostFtdcDateType;
    ExpireDate: TThostFtdcDateType;
    StartDelivDate: TThostFtdcDateType;
    EndDelivDate: TThostFtdcDateType;
    InstLifePhase: TThostFtdcInstLifePhaseType;
    IsTrading: TThostFtdcBoolType;
    PositionType: TThostFtdcPositionTypeType;
    PositionDateType: TThostFtdcPositionDateTypeType;
    LongMarginRatio: TThostFtdcRatioType;
    ShortMarginRatio: TThostFtdcRatioType;
    MaxMarginSideAlgorithm: TThostFtdcMaxMarginSideAlgorithmType;
    reserve4: TThostFtdcOldInstrumentIDType;
    StrikePrice: TThostFtdcPriceType;
    OptionsType: TThostFtdcOptionsTypeType;
    UnderlyingMultiple: TThostFtdcUnderlyingMultipleType;
    CombinationType: TThostFtdcCombinationTypeType;
    InstrumentID: TThostFtdcInstrumentIDType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
    ProductID: TThostFtdcInstrumentIDType;
    UnderlyingInstrID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcInstrumentField) <> 616}{$MESSAGE Error 'struct TThostFtdcInstrumentField size mismatch: expect 616'}{$IFEND}

  PThostFtdcBrokerField = ^TThostFtdcBrokerField;
  TThostFtdcBrokerField = record
    BrokerID: TThostFtdcBrokerIDType;
    BrokerAbbr: TThostFtdcBrokerAbbrType;
    BrokerName: TThostFtdcBrokerNameType;
    IsActive: TThostFtdcBoolType;
  end;
  {$IF SizeOf(TThostFtdcBrokerField) <> 108}{$MESSAGE Error 'struct TThostFtdcBrokerField size mismatch: expect 108'}{$IFEND}

  PThostFtdcTraderField = ^TThostFtdcTraderField;
  TThostFtdcTraderField = record
    ExchangeID: TThostFtdcExchangeIDType;
    TraderID: TThostFtdcTraderIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    Password: TThostFtdcPasswordType;
    InstallCount: TThostFtdcInstallCountType;
    BrokerID: TThostFtdcBrokerIDType;
    OrderCancelAlg: TThostFtdcOrderCancelAlgType;
    TradeInstallCount: TThostFtdcInstallCountType;
    MDInstallCount: TThostFtdcInstallCountType;
  end;
  {$IF SizeOf(TThostFtdcTraderField) <> 108}{$MESSAGE Error 'struct TThostFtdcTraderField size mismatch: expect 108'}{$IFEND}

  PThostFtdcInvestorField = ^TThostFtdcInvestorField;
  TThostFtdcInvestorField = record
    InvestorID: TThostFtdcInvestorIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorGroupID: TThostFtdcInvestorIDType;
    InvestorName: TThostFtdcPartyNameType;
    IdentifiedCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    IsActive: TThostFtdcBoolType;
    Telephone: TThostFtdcTelephoneType;
    Address: TThostFtdcAddressType;
    OpenDate: TThostFtdcDateType;
    Mobile: TThostFtdcMobileType;
    CommModelID: TThostFtdcInvestorIDType;
    MarginModelID: TThostFtdcInvestorIDType;
    IsOrderFreq: TThostFtdcEnumBoolType;
    IsOpenVolLimit: TThostFtdcEnumBoolType;
  end;
  {$IF SizeOf(TThostFtdcInvestorField) <> 396}{$MESSAGE Error 'struct TThostFtdcInvestorField size mismatch: expect 396'}{$IFEND}

  PThostFtdcTradingCodeField = ^TThostFtdcTradingCodeField;
  TThostFtdcTradingCodeField = record
    InvestorID: TThostFtdcInvestorIDType;
    BrokerID: TThostFtdcBrokerIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ClientID: TThostFtdcClientIDType;
    IsActive: TThostFtdcBoolType;
    ClientIDType: TThostFtdcClientIDTypeType;
    BranchID: TThostFtdcBranchIDType;
    BizType: TThostFtdcBizTypeType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
  end;
  {$IF SizeOf(TThostFtdcTradingCodeField) <> 76}{$MESSAGE Error 'struct TThostFtdcTradingCodeField size mismatch: expect 76'}{$IFEND}

  PThostFtdcPartBrokerField = ^TThostFtdcPartBrokerField;
  TThostFtdcPartBrokerField = record
    BrokerID: TThostFtdcBrokerIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    IsActive: TThostFtdcBoolType;
  end;
  {$IF SizeOf(TThostFtdcPartBrokerField) <> 36}{$MESSAGE Error 'struct TThostFtdcPartBrokerField size mismatch: expect 36'}{$IFEND}

  PThostFtdcSuperUserField = ^TThostFtdcSuperUserField;
  TThostFtdcSuperUserField = record
    UserID: TThostFtdcUserIDType;
    UserName: TThostFtdcUserNameType;
    Password: TThostFtdcPasswordType;
    IsActive: TThostFtdcBoolType;
  end;
  {$IF SizeOf(TThostFtdcSuperUserField) <> 144}{$MESSAGE Error 'struct TThostFtdcSuperUserField size mismatch: expect 144'}{$IFEND}

  PThostFtdcSuperUserFunctionField = ^TThostFtdcSuperUserFunctionField;
  TThostFtdcSuperUserFunctionField = record
    UserID: TThostFtdcUserIDType;
    FunctionCode: TThostFtdcFunctionCodeType;
  end;
  {$IF SizeOf(TThostFtdcSuperUserFunctionField) <> 17}{$MESSAGE Error 'struct TThostFtdcSuperUserFunctionField size mismatch: expect 17'}{$IFEND}

  PThostFtdcInvestorGroupField = ^TThostFtdcInvestorGroupField;
  TThostFtdcInvestorGroupField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorGroupID: TThostFtdcInvestorIDType;
    InvestorGroupName: TThostFtdcInvestorGroupNameType;
  end;
  {$IF SizeOf(TThostFtdcInvestorGroupField) <> 65}{$MESSAGE Error 'struct TThostFtdcInvestorGroupField size mismatch: expect 65'}{$IFEND}

  PThostFtdcTradingAccountField = ^TThostFtdcTradingAccountField;
  TThostFtdcTradingAccountField = record
    BrokerID: TThostFtdcBrokerIDType;
    AccountID: TThostFtdcAccountIDType;
    PreMortgage: TThostFtdcMoneyType;
    PreCredit: TThostFtdcMoneyType;
    PreDeposit: TThostFtdcMoneyType;
    PreBalance: TThostFtdcMoneyType;
    PreMargin: TThostFtdcMoneyType;
    InterestBase: TThostFtdcMoneyType;
    Interest: TThostFtdcMoneyType;
    Deposit: TThostFtdcMoneyType;
    Withdraw: TThostFtdcMoneyType;
    FrozenMargin: TThostFtdcMoneyType;
    FrozenCash: TThostFtdcMoneyType;
    FrozenCommission: TThostFtdcMoneyType;
    CurrMargin: TThostFtdcMoneyType;
    CashIn: TThostFtdcMoneyType;
    Commission: TThostFtdcMoneyType;
    CloseProfit: TThostFtdcMoneyType;
    PositionProfit: TThostFtdcMoneyType;
    Balance: TThostFtdcMoneyType;
    Available: TThostFtdcMoneyType;
    WithdrawQuota: TThostFtdcMoneyType;
    Reserve: TThostFtdcMoneyType;
    TradingDay: TThostFtdcDateType;
    SettlementID: TThostFtdcSettlementIDType;
    Credit: TThostFtdcMoneyType;
    Mortgage: TThostFtdcMoneyType;
    ExchangeMargin: TThostFtdcMoneyType;
    DeliveryMargin: TThostFtdcMoneyType;
    ExchangeDeliveryMargin: TThostFtdcMoneyType;
    ReserveBalance: TThostFtdcMoneyType;
    CurrencyID: TThostFtdcCurrencyIDType;
    PreFundMortgageIn: TThostFtdcMoneyType;
    PreFundMortgageOut: TThostFtdcMoneyType;
    FundMortgageIn: TThostFtdcMoneyType;
    FundMortgageOut: TThostFtdcMoneyType;
    FundMortgageAvailable: TThostFtdcMoneyType;
    MortgageableFund: TThostFtdcMoneyType;
    SpecProductMargin: TThostFtdcMoneyType;
    SpecProductFrozenMargin: TThostFtdcMoneyType;
    SpecProductCommission: TThostFtdcMoneyType;
    SpecProductFrozenCommission: TThostFtdcMoneyType;
    SpecProductPositionProfit: TThostFtdcMoneyType;
    SpecProductCloseProfit: TThostFtdcMoneyType;
    SpecProductPositionProfitByAlg: TThostFtdcMoneyType;
    SpecProductExchangeMargin: TThostFtdcMoneyType;
    BizType: TThostFtdcBizTypeType;
    FrozenSwap: TThostFtdcMoneyType;
    RemainSwap: TThostFtdcMoneyType;
    OptionValue: TThostFtdcMoneyType;
  end;
  {$IF SizeOf(TThostFtdcTradingAccountField) <> 408}{$MESSAGE Error 'struct TThostFtdcTradingAccountField size mismatch: expect 408'}{$IFEND}

  PThostFtdcInvestorPositionField = ^TThostFtdcInvestorPositionField;
  TThostFtdcInvestorPositionField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    PosiDirection: TThostFtdcPosiDirectionType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    PositionDate: TThostFtdcPositionDateType;
    YdPosition: TThostFtdcVolumeType;
    Position: TThostFtdcVolumeType;
    LongFrozen: TThostFtdcVolumeType;
    ShortFrozen: TThostFtdcVolumeType;
    LongFrozenAmount: TThostFtdcMoneyType;
    ShortFrozenAmount: TThostFtdcMoneyType;
    OpenVolume: TThostFtdcVolumeType;
    CloseVolume: TThostFtdcVolumeType;
    OpenAmount: TThostFtdcMoneyType;
    CloseAmount: TThostFtdcMoneyType;
    PositionCost: TThostFtdcMoneyType;
    PreMargin: TThostFtdcMoneyType;
    UseMargin: TThostFtdcMoneyType;
    FrozenMargin: TThostFtdcMoneyType;
    FrozenCash: TThostFtdcMoneyType;
    FrozenCommission: TThostFtdcMoneyType;
    CashIn: TThostFtdcMoneyType;
    Commission: TThostFtdcMoneyType;
    CloseProfit: TThostFtdcMoneyType;
    PositionProfit: TThostFtdcMoneyType;
    PreSettlementPrice: TThostFtdcPriceType;
    SettlementPrice: TThostFtdcPriceType;
    TradingDay: TThostFtdcDateType;
    SettlementID: TThostFtdcSettlementIDType;
    OpenCost: TThostFtdcMoneyType;
    ExchangeMargin: TThostFtdcMoneyType;
    CombPosition: TThostFtdcVolumeType;
    CombLongFrozen: TThostFtdcVolumeType;
    CombShortFrozen: TThostFtdcVolumeType;
    CloseProfitByDate: TThostFtdcMoneyType;
    CloseProfitByTrade: TThostFtdcMoneyType;
    TodayPosition: TThostFtdcVolumeType;
    MarginRateByMoney: TThostFtdcRatioType;
    MarginRateByVolume: TThostFtdcRatioType;
    StrikeFrozen: TThostFtdcVolumeType;
    StrikeFrozenAmount: TThostFtdcMoneyType;
    AbandonFrozen: TThostFtdcVolumeType;
    ExchangeID: TThostFtdcExchangeIDType;
    YdStrikeFrozen: TThostFtdcVolumeType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    PositionCostOffset: TThostFtdcMoneyType;
    TasPosition: TThostFtdcVolumeType;
    TasPositionCost: TThostFtdcMoneyType;
    InstrumentID: TThostFtdcInstrumentIDType;
    OptionValue: TThostFtdcMoneyType;
  end;
  {$IF SizeOf(TThostFtdcInvestorPositionField) <> 480}{$MESSAGE Error 'struct TThostFtdcInvestorPositionField size mismatch: expect 480'}{$IFEND}

  PThostFtdcInstrumentMarginRateField = ^TThostFtdcInstrumentMarginRateField;
  TThostFtdcInstrumentMarginRateField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    InvestorRange: TThostFtdcInvestorRangeType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    LongMarginRatioByMoney: TThostFtdcRatioType;
    LongMarginRatioByVolume: TThostFtdcMoneyType;
    ShortMarginRatioByMoney: TThostFtdcRatioType;
    ShortMarginRatioByVolume: TThostFtdcMoneyType;
    IsRelative: TThostFtdcBoolType;
    ExchangeID: TThostFtdcExchangeIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcInstrumentMarginRateField) <> 208}{$MESSAGE Error 'struct TThostFtdcInstrumentMarginRateField size mismatch: expect 208'}{$IFEND}

  PThostFtdcInstrumentCommissionRateField = ^TThostFtdcInstrumentCommissionRateField;
  TThostFtdcInstrumentCommissionRateField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    InvestorRange: TThostFtdcInvestorRangeType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    OpenRatioByMoney: TThostFtdcRatioType;
    OpenRatioByVolume: TThostFtdcRatioType;
    CloseRatioByMoney: TThostFtdcRatioType;
    CloseRatioByVolume: TThostFtdcRatioType;
    CloseTodayRatioByMoney: TThostFtdcRatioType;
    CloseTodayRatioByVolume: TThostFtdcRatioType;
    ExchangeID: TThostFtdcExchangeIDType;
    BizType: TThostFtdcBizTypeType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcInstrumentCommissionRateField) <> 216}{$MESSAGE Error 'struct TThostFtdcInstrumentCommissionRateField size mismatch: expect 216'}{$IFEND}

  PThostFtdcDepthMarketDataField = ^TThostFtdcDepthMarketDataField;
  TThostFtdcDepthMarketDataField = record
    TradingDay: TThostFtdcDateType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    reserve2: TThostFtdcOldExchangeInstIDType;
    LastPrice: TThostFtdcPriceType;
    PreSettlementPrice: TThostFtdcPriceType;
    PreClosePrice: TThostFtdcPriceType;
    PreOpenInterest: TThostFtdcLargeVolumeType;
    OpenPrice: TThostFtdcPriceType;
    HighestPrice: TThostFtdcPriceType;
    LowestPrice: TThostFtdcPriceType;
    Volume: TThostFtdcVolumeType;
    Turnover: TThostFtdcMoneyType;
    OpenInterest: TThostFtdcLargeVolumeType;
    ClosePrice: TThostFtdcPriceType;
    SettlementPrice: TThostFtdcPriceType;
    UpperLimitPrice: TThostFtdcPriceType;
    LowerLimitPrice: TThostFtdcPriceType;
    PreDelta: TThostFtdcRatioType;
    CurrDelta: TThostFtdcRatioType;
    UpdateTime: TThostFtdcTimeType;
    UpdateMillisec: TThostFtdcMillisecType;
    BidPrice1: TThostFtdcPriceType;
    BidVolume1: TThostFtdcVolumeType;
    AskPrice1: TThostFtdcPriceType;
    AskVolume1: TThostFtdcVolumeType;
    BidPrice2: TThostFtdcPriceType;
    BidVolume2: TThostFtdcVolumeType;
    AskPrice2: TThostFtdcPriceType;
    AskVolume2: TThostFtdcVolumeType;
    BidPrice3: TThostFtdcPriceType;
    BidVolume3: TThostFtdcVolumeType;
    AskPrice3: TThostFtdcPriceType;
    AskVolume3: TThostFtdcVolumeType;
    BidPrice4: TThostFtdcPriceType;
    BidVolume4: TThostFtdcVolumeType;
    AskPrice4: TThostFtdcPriceType;
    AskVolume4: TThostFtdcVolumeType;
    BidPrice5: TThostFtdcPriceType;
    BidVolume5: TThostFtdcVolumeType;
    AskPrice5: TThostFtdcPriceType;
    AskVolume5: TThostFtdcVolumeType;
    AveragePrice: TThostFtdcPriceType;
    ActionDay: TThostFtdcDateType;
    InstrumentID: TThostFtdcInstrumentIDType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
    BandingUpperPrice: TThostFtdcPriceType;
    BandingLowerPrice: TThostFtdcPriceType;
  end;
  {$IF SizeOf(TThostFtdcDepthMarketDataField) <> 584}{$MESSAGE Error 'struct TThostFtdcDepthMarketDataField size mismatch: expect 584'}{$IFEND}

  PThostFtdcInstrumentTradingRightField = ^TThostFtdcInstrumentTradingRightField;
  TThostFtdcInstrumentTradingRightField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    InvestorRange: TThostFtdcInvestorRangeType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    TradingRight: TThostFtdcTradingRightType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcInstrumentTradingRightField) <> 138}{$MESSAGE Error 'struct TThostFtdcInstrumentTradingRightField size mismatch: expect 138'}{$IFEND}

  PThostFtdcBrokerUserField = ^TThostFtdcBrokerUserField;
  TThostFtdcBrokerUserField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    UserName: TThostFtdcUserNameType;
    UserType: TThostFtdcUserTypeType;
    IsActive: TThostFtdcBoolType;
    IsUsingOTP: TThostFtdcBoolType;
    IsAuthForce: TThostFtdcBoolType;
  end;
  {$IF SizeOf(TThostFtdcBrokerUserField) <> 124}{$MESSAGE Error 'struct TThostFtdcBrokerUserField size mismatch: expect 124'}{$IFEND}

  PThostFtdcBrokerUserPasswordField = ^TThostFtdcBrokerUserPasswordField;
  TThostFtdcBrokerUserPasswordField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    Password: TThostFtdcPasswordType;
    LastUpdateTime: TThostFtdcDateTimeType;
    LastLoginTime: TThostFtdcDateTimeType;
    ExpireDate: TThostFtdcDateType;
    WeakExpireDate: TThostFtdcDateType;
  end;
  {$IF SizeOf(TThostFtdcBrokerUserPasswordField) <> 120}{$MESSAGE Error 'struct TThostFtdcBrokerUserPasswordField size mismatch: expect 120'}{$IFEND}

  PThostFtdcBrokerUserFunctionField = ^TThostFtdcBrokerUserFunctionField;
  TThostFtdcBrokerUserFunctionField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    BrokerFunctionCode: TThostFtdcBrokerFunctionCodeType;
  end;
  {$IF SizeOf(TThostFtdcBrokerUserFunctionField) <> 28}{$MESSAGE Error 'struct TThostFtdcBrokerUserFunctionField size mismatch: expect 28'}{$IFEND}

  PThostFtdcTraderOfferField = ^TThostFtdcTraderOfferField;
  TThostFtdcTraderOfferField = record
    ExchangeID: TThostFtdcExchangeIDType;
    TraderID: TThostFtdcTraderIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    Password: TThostFtdcPasswordType;
    InstallID: TThostFtdcInstallIDType;
    OrderLocalID: TThostFtdcOrderLocalIDType;
    TraderConnectStatus: TThostFtdcTraderConnectStatusType;
    ConnectRequestDate: TThostFtdcDateType;
    ConnectRequestTime: TThostFtdcTimeType;
    LastReportDate: TThostFtdcDateType;
    LastReportTime: TThostFtdcTimeType;
    ConnectDate: TThostFtdcDateType;
    ConnectTime: TThostFtdcTimeType;
    StartDate: TThostFtdcDateType;
    StartTime: TThostFtdcTimeType;
    TradingDay: TThostFtdcDateType;
    BrokerID: TThostFtdcBrokerIDType;
    MaxTradeID: TThostFtdcTradeIDType;
    MaxOrderMessageReference: TThostFtdcReturnCodeType;
    OrderCancelAlg: TThostFtdcOrderCancelAlgType;
  end;
  {$IF SizeOf(TThostFtdcTraderOfferField) <> 224}{$MESSAGE Error 'struct TThostFtdcTraderOfferField size mismatch: expect 224'}{$IFEND}

  PThostFtdcSettlementInfoField = ^TThostFtdcSettlementInfoField;
  TThostFtdcSettlementInfoField = record
    TradingDay: TThostFtdcDateType;
    SettlementID: TThostFtdcSettlementIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    SequenceNo: TThostFtdcSequenceNoType;
    Content: TThostFtdcContentType;
    AccountID: TThostFtdcAccountIDType;
    CurrencyID: TThostFtdcCurrencyIDType;
  end;
  {$IF SizeOf(TThostFtdcSettlementInfoField) <> 564}{$MESSAGE Error 'struct TThostFtdcSettlementInfoField size mismatch: expect 564'}{$IFEND}

  PThostFtdcInstrumentMarginRateAdjustField = ^TThostFtdcInstrumentMarginRateAdjustField;
  TThostFtdcInstrumentMarginRateAdjustField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    InvestorRange: TThostFtdcInvestorRangeType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    LongMarginRatioByMoney: TThostFtdcRatioType;
    LongMarginRatioByVolume: TThostFtdcMoneyType;
    ShortMarginRatioByMoney: TThostFtdcRatioType;
    ShortMarginRatioByVolume: TThostFtdcMoneyType;
    IsRelative: TThostFtdcBoolType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcInstrumentMarginRateAdjustField) <> 184}{$MESSAGE Error 'struct TThostFtdcInstrumentMarginRateAdjustField size mismatch: expect 184'}{$IFEND}

  PThostFtdcExchangeMarginRateField = ^TThostFtdcExchangeMarginRateField;
  TThostFtdcExchangeMarginRateField = record
    BrokerID: TThostFtdcBrokerIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    LongMarginRatioByMoney: TThostFtdcRatioType;
    LongMarginRatioByVolume: TThostFtdcMoneyType;
    ShortMarginRatioByMoney: TThostFtdcRatioType;
    ShortMarginRatioByVolume: TThostFtdcMoneyType;
    ExchangeID: TThostFtdcExchangeIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcExchangeMarginRateField) <> 176}{$MESSAGE Error 'struct TThostFtdcExchangeMarginRateField size mismatch: expect 176'}{$IFEND}

  PThostFtdcExchangeMarginRateAdjustField = ^TThostFtdcExchangeMarginRateAdjustField;
  TThostFtdcExchangeMarginRateAdjustField = record
    BrokerID: TThostFtdcBrokerIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    LongMarginRatioByMoney: TThostFtdcRatioType;
    LongMarginRatioByVolume: TThostFtdcMoneyType;
    ShortMarginRatioByMoney: TThostFtdcRatioType;
    ShortMarginRatioByVolume: TThostFtdcMoneyType;
    ExchLongMarginRatioByMoney: TThostFtdcRatioType;
    ExchLongMarginRatioByVolume: TThostFtdcMoneyType;
    ExchShortMarginRatioByMoney: TThostFtdcRatioType;
    ExchShortMarginRatioByVolume: TThostFtdcMoneyType;
    NoLongMarginRatioByMoney: TThostFtdcRatioType;
    NoLongMarginRatioByVolume: TThostFtdcMoneyType;
    NoShortMarginRatioByMoney: TThostFtdcRatioType;
    NoShortMarginRatioByVolume: TThostFtdcMoneyType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcExchangeMarginRateAdjustField) <> 232}{$MESSAGE Error 'struct TThostFtdcExchangeMarginRateAdjustField size mismatch: expect 232'}{$IFEND}

  PThostFtdcExchangeRateField = ^TThostFtdcExchangeRateField;
  TThostFtdcExchangeRateField = record
    BrokerID: TThostFtdcBrokerIDType;
    FromCurrencyID: TThostFtdcCurrencyIDType;
    FromCurrencyUnit: TThostFtdcCurrencyUnitType;
    ToCurrencyID: TThostFtdcCurrencyIDType;
    ExchangeRate: TThostFtdcExchangeRateType;
  end;
  {$IF SizeOf(TThostFtdcExchangeRateField) <> 40}{$MESSAGE Error 'struct TThostFtdcExchangeRateField size mismatch: expect 40'}{$IFEND}

  PThostFtdcSettlementRefField = ^TThostFtdcSettlementRefField;
  TThostFtdcSettlementRefField = record
    TradingDay: TThostFtdcDateType;
    SettlementID: TThostFtdcSettlementIDType;
  end;
  {$IF SizeOf(TThostFtdcSettlementRefField) <> 16}{$MESSAGE Error 'struct TThostFtdcSettlementRefField size mismatch: expect 16'}{$IFEND}

  PThostFtdcCurrentTimeField = ^TThostFtdcCurrentTimeField;
  TThostFtdcCurrentTimeField = record
    CurrDate: TThostFtdcDateType;
    CurrTime: TThostFtdcTimeType;
    CurrMillisec: TThostFtdcMillisecType;
    ActionDay: TThostFtdcDateType;
  end;
  {$IF SizeOf(TThostFtdcCurrentTimeField) <> 36}{$MESSAGE Error 'struct TThostFtdcCurrentTimeField size mismatch: expect 36'}{$IFEND}

  PThostFtdcCommPhaseField = ^TThostFtdcCommPhaseField;
  TThostFtdcCommPhaseField = record
    TradingDay: TThostFtdcDateType;
    CommPhaseNo: TThostFtdcCommPhaseNoType;
    SystemID: TThostFtdcSystemIDType;
  end;
  {$IF SizeOf(TThostFtdcCommPhaseField) <> 34}{$MESSAGE Error 'struct TThostFtdcCommPhaseField size mismatch: expect 34'}{$IFEND}

  PThostFtdcLoginInfoField = ^TThostFtdcLoginInfoField;
  TThostFtdcLoginInfoField = record
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    LoginDate: TThostFtdcDateType;
    LoginTime: TThostFtdcTimeType;
    reserve1: TThostFtdcOldIPAddressType;
    UserProductInfo: TThostFtdcProductInfoType;
    InterfaceProductInfo: TThostFtdcProductInfoType;
    ProtocolInfo: TThostFtdcProtocolInfoType;
    SystemName: TThostFtdcSystemNameType;
    PasswordDeprecated: TThostFtdcPasswordType;
    MaxOrderRef: TThostFtdcOrderRefType;
    SHFETime: TThostFtdcTimeType;
    DCETime: TThostFtdcTimeType;
    CZCETime: TThostFtdcTimeType;
    FFEXTime: TThostFtdcTimeType;
    MacAddress: TThostFtdcMacAddressType;
    OneTimePassword: TThostFtdcPasswordType;
    INETime: TThostFtdcTimeType;
    IsQryControl: TThostFtdcBoolType;
    LoginRemark: TThostFtdcLoginRemarkType;
    Password: TThostFtdcPasswordType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcLoginInfoField) <> 420}{$MESSAGE Error 'struct TThostFtdcLoginInfoField size mismatch: expect 420'}{$IFEND}

  PThostFtdcLogoutAllField = ^TThostFtdcLogoutAllField;
  TThostFtdcLogoutAllField = record
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    SystemName: TThostFtdcSystemNameType;
  end;
  {$IF SizeOf(TThostFtdcLogoutAllField) <> 52}{$MESSAGE Error 'struct TThostFtdcLogoutAllField size mismatch: expect 52'}{$IFEND}

  PThostFtdcFrontStatusField = ^TThostFtdcFrontStatusField;
  TThostFtdcFrontStatusField = record
    FrontID: TThostFtdcFrontIDType;
    LastReportDate: TThostFtdcDateType;
    LastReportTime: TThostFtdcTimeType;
    IsActive: TThostFtdcBoolType;
  end;
  {$IF SizeOf(TThostFtdcFrontStatusField) <> 28}{$MESSAGE Error 'struct TThostFtdcFrontStatusField size mismatch: expect 28'}{$IFEND}

  PThostFtdcUserPasswordUpdateField = ^TThostFtdcUserPasswordUpdateField;
  TThostFtdcUserPasswordUpdateField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    OldPassword: TThostFtdcPasswordType;
    NewPassword: TThostFtdcPasswordType;
  end;
  {$IF SizeOf(TThostFtdcUserPasswordUpdateField) <> 109}{$MESSAGE Error 'struct TThostFtdcUserPasswordUpdateField size mismatch: expect 109'}{$IFEND}

  PThostFtdcInputOrderField = ^TThostFtdcInputOrderField;
  TThostFtdcInputOrderField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    OrderRef: TThostFtdcOrderRefType;
    UserID: TThostFtdcUserIDType;
    OrderPriceType: TThostFtdcOrderPriceTypeType;
    Direction: TThostFtdcDirectionType;
    CombOffsetFlag: TThostFtdcCombOffsetFlagType;
    CombHedgeFlag: TThostFtdcCombHedgeFlagType;
    LimitPrice: TThostFtdcPriceType;
    VolumeTotalOriginal: TThostFtdcVolumeType;
    TimeCondition: TThostFtdcTimeConditionType;
    GTDDate: TThostFtdcDateType;
    VolumeCondition: TThostFtdcVolumeConditionType;
    MinVolume: TThostFtdcVolumeType;
    ContingentCondition: TThostFtdcContingentConditionType;
    StopPrice: TThostFtdcPriceType;
    ForceCloseReason: TThostFtdcForceCloseReasonType;
    IsAutoSuspend: TThostFtdcBoolType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    RequestID: TThostFtdcRequestIDType;
    UserForceClose: TThostFtdcBoolType;
    IsSwapOrder: TThostFtdcBoolType;
    ExchangeID: TThostFtdcExchangeIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    AccountID: TThostFtdcAccountIDType;
    CurrencyID: TThostFtdcCurrencyIDType;
    ClientID: TThostFtdcClientIDType;
    reserve2: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    InstrumentID: TThostFtdcInstrumentIDType;
    IPAddress: TThostFtdcIPAddressType;
    OrderMemo: TThostFtdcOrderMemoType;
    SessionReqSeq: TThostFtdcSequenceNo12Type;
  end;
  {$IF SizeOf(TThostFtdcInputOrderField) <> 408}{$MESSAGE Error 'struct TThostFtdcInputOrderField size mismatch: expect 408'}{$IFEND}

  PThostFtdcOrderField = ^TThostFtdcOrderField;
  TThostFtdcOrderField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    OrderRef: TThostFtdcOrderRefType;
    UserID: TThostFtdcUserIDType;
    OrderPriceType: TThostFtdcOrderPriceTypeType;
    Direction: TThostFtdcDirectionType;
    CombOffsetFlag: TThostFtdcCombOffsetFlagType;
    CombHedgeFlag: TThostFtdcCombHedgeFlagType;
    LimitPrice: TThostFtdcPriceType;
    VolumeTotalOriginal: TThostFtdcVolumeType;
    TimeCondition: TThostFtdcTimeConditionType;
    GTDDate: TThostFtdcDateType;
    VolumeCondition: TThostFtdcVolumeConditionType;
    MinVolume: TThostFtdcVolumeType;
    ContingentCondition: TThostFtdcContingentConditionType;
    StopPrice: TThostFtdcPriceType;
    ForceCloseReason: TThostFtdcForceCloseReasonType;
    IsAutoSuspend: TThostFtdcBoolType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    RequestID: TThostFtdcRequestIDType;
    OrderLocalID: TThostFtdcOrderLocalIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    reserve2: TThostFtdcOldExchangeInstIDType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    OrderSubmitStatus: TThostFtdcOrderSubmitStatusType;
    NotifySequence: TThostFtdcSequenceNoType;
    TradingDay: TThostFtdcDateType;
    SettlementID: TThostFtdcSettlementIDType;
    OrderSysID: TThostFtdcOrderSysIDType;
    OrderSource: TThostFtdcOrderSourceType;
    OrderStatus: TThostFtdcOrderStatusType;
    OrderType: TThostFtdcOrderTypeType;
    VolumeTraded: TThostFtdcVolumeType;
    VolumeTotal: TThostFtdcVolumeType;
    InsertDate: TThostFtdcDateType;
    InsertTime: TThostFtdcTimeType;
    ActiveTime: TThostFtdcTimeType;
    SuspendTime: TThostFtdcTimeType;
    UpdateTime: TThostFtdcTimeType;
    CancelTime: TThostFtdcTimeType;
    ActiveTraderID: TThostFtdcTraderIDType;
    ClearingPartID: TThostFtdcParticipantIDType;
    SequenceNo: TThostFtdcSequenceNoType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    UserProductInfo: TThostFtdcProductInfoType;
    StatusMsg: TThostFtdcErrorMsgType;
    UserForceClose: TThostFtdcBoolType;
    ActiveUserID: TThostFtdcUserIDType;
    BrokerOrderSeq: TThostFtdcSequenceNoType;
    RelativeOrderSysID: TThostFtdcOrderSysIDType;
    ZCETotalTradedVolume: TThostFtdcVolumeType;
    IsSwapOrder: TThostFtdcBoolType;
    BranchID: TThostFtdcBranchIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    AccountID: TThostFtdcAccountIDType;
    CurrencyID: TThostFtdcCurrencyIDType;
    reserve3: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    InstrumentID: TThostFtdcInstrumentIDType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
    IPAddress: TThostFtdcIPAddressType;
    OrderMemo: TThostFtdcOrderMemoType;
    SessionReqSeq: TThostFtdcSequenceNo12Type;
  end;
  {$IF SizeOf(TThostFtdcOrderField) <> 872}{$MESSAGE Error 'struct TThostFtdcOrderField size mismatch: expect 872'}{$IFEND}

  PThostFtdcExchangeOrderField = ^TThostFtdcExchangeOrderField;
  TThostFtdcExchangeOrderField = record
    OrderPriceType: TThostFtdcOrderPriceTypeType;
    Direction: TThostFtdcDirectionType;
    CombOffsetFlag: TThostFtdcCombOffsetFlagType;
    CombHedgeFlag: TThostFtdcCombHedgeFlagType;
    LimitPrice: TThostFtdcPriceType;
    VolumeTotalOriginal: TThostFtdcVolumeType;
    TimeCondition: TThostFtdcTimeConditionType;
    GTDDate: TThostFtdcDateType;
    VolumeCondition: TThostFtdcVolumeConditionType;
    MinVolume: TThostFtdcVolumeType;
    ContingentCondition: TThostFtdcContingentConditionType;
    StopPrice: TThostFtdcPriceType;
    ForceCloseReason: TThostFtdcForceCloseReasonType;
    IsAutoSuspend: TThostFtdcBoolType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    RequestID: TThostFtdcRequestIDType;
    OrderLocalID: TThostFtdcOrderLocalIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    reserve1: TThostFtdcOldExchangeInstIDType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    OrderSubmitStatus: TThostFtdcOrderSubmitStatusType;
    NotifySequence: TThostFtdcSequenceNoType;
    TradingDay: TThostFtdcDateType;
    SettlementID: TThostFtdcSettlementIDType;
    OrderSysID: TThostFtdcOrderSysIDType;
    OrderSource: TThostFtdcOrderSourceType;
    OrderStatus: TThostFtdcOrderStatusType;
    OrderType: TThostFtdcOrderTypeType;
    VolumeTraded: TThostFtdcVolumeType;
    VolumeTotal: TThostFtdcVolumeType;
    InsertDate: TThostFtdcDateType;
    InsertTime: TThostFtdcTimeType;
    ActiveTime: TThostFtdcTimeType;
    SuspendTime: TThostFtdcTimeType;
    UpdateTime: TThostFtdcTimeType;
    CancelTime: TThostFtdcTimeType;
    ActiveTraderID: TThostFtdcTraderIDType;
    ClearingPartID: TThostFtdcParticipantIDType;
    SequenceNo: TThostFtdcSequenceNoType;
    BranchID: TThostFtdcBranchIDType;
    reserve2: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcExchangeOrderField) <> 504}{$MESSAGE Error 'struct TThostFtdcExchangeOrderField size mismatch: expect 504'}{$IFEND}

  PThostFtdcExchangeOrderInsertErrorField = ^TThostFtdcExchangeOrderInsertErrorField;
  TThostFtdcExchangeOrderInsertErrorField = record
    ExchangeID: TThostFtdcExchangeIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    OrderLocalID: TThostFtdcOrderLocalIDType;
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
  end;
  {$IF SizeOf(TThostFtdcExchangeOrderInsertErrorField) <> 152}{$MESSAGE Error 'struct TThostFtdcExchangeOrderInsertErrorField size mismatch: expect 152'}{$IFEND}

  PThostFtdcInputOrderActionField = ^TThostFtdcInputOrderActionField;
  TThostFtdcInputOrderActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    OrderActionRef: TThostFtdcOrderActionRefType;
    OrderRef: TThostFtdcOrderRefType;
    RequestID: TThostFtdcRequestIDType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    OrderSysID: TThostFtdcOrderSysIDType;
    ActionFlag: TThostFtdcActionFlagType;
    LimitPrice: TThostFtdcPriceType;
    VolumeChange: TThostFtdcVolumeType;
    UserID: TThostFtdcUserIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    reserve2: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    InstrumentID: TThostFtdcInstrumentIDType;
    IPAddress: TThostFtdcIPAddressType;
    OrderMemo: TThostFtdcOrderMemoType;
    SessionReqSeq: TThostFtdcSequenceNo12Type;
  end;
  {$IF SizeOf(TThostFtdcInputOrderActionField) <> 336}{$MESSAGE Error 'struct TThostFtdcInputOrderActionField size mismatch: expect 336'}{$IFEND}

  PThostFtdcOrderActionField = ^TThostFtdcOrderActionField;
  TThostFtdcOrderActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    OrderActionRef: TThostFtdcOrderActionRefType;
    OrderRef: TThostFtdcOrderRefType;
    RequestID: TThostFtdcRequestIDType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    OrderSysID: TThostFtdcOrderSysIDType;
    ActionFlag: TThostFtdcActionFlagType;
    LimitPrice: TThostFtdcPriceType;
    VolumeChange: TThostFtdcVolumeType;
    ActionDate: TThostFtdcDateType;
    ActionTime: TThostFtdcTimeType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    OrderLocalID: TThostFtdcOrderLocalIDType;
    ActionLocalID: TThostFtdcOrderLocalIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    OrderActionStatus: TThostFtdcOrderActionStatusType;
    UserID: TThostFtdcUserIDType;
    StatusMsg: TThostFtdcErrorMsgType;
    reserve1: TThostFtdcOldInstrumentIDType;
    BranchID: TThostFtdcBranchIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    reserve2: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    InstrumentID: TThostFtdcInstrumentIDType;
    IPAddress: TThostFtdcIPAddressType;
    OrderMemo: TThostFtdcOrderMemoType;
    SessionReqSeq: TThostFtdcSequenceNo12Type;
  end;
  {$IF SizeOf(TThostFtdcOrderActionField) <> 536}{$MESSAGE Error 'struct TThostFtdcOrderActionField size mismatch: expect 536'}{$IFEND}

  PThostFtdcExchangeOrderActionField = ^TThostFtdcExchangeOrderActionField;
  TThostFtdcExchangeOrderActionField = record
    ExchangeID: TThostFtdcExchangeIDType;
    OrderSysID: TThostFtdcOrderSysIDType;
    ActionFlag: TThostFtdcActionFlagType;
    LimitPrice: TThostFtdcPriceType;
    VolumeChange: TThostFtdcVolumeType;
    ActionDate: TThostFtdcDateType;
    ActionTime: TThostFtdcTimeType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    OrderLocalID: TThostFtdcOrderLocalIDType;
    ActionLocalID: TThostFtdcOrderLocalIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    OrderActionStatus: TThostFtdcOrderActionStatusType;
    UserID: TThostFtdcUserIDType;
    BranchID: TThostFtdcBranchIDType;
    reserve1: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcExchangeOrderActionField) <> 256}{$MESSAGE Error 'struct TThostFtdcExchangeOrderActionField size mismatch: expect 256'}{$IFEND}

  PThostFtdcExchangeOrderActionErrorField = ^TThostFtdcExchangeOrderActionErrorField;
  TThostFtdcExchangeOrderActionErrorField = record
    ExchangeID: TThostFtdcExchangeIDType;
    OrderSysID: TThostFtdcOrderSysIDType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    OrderLocalID: TThostFtdcOrderLocalIDType;
    ActionLocalID: TThostFtdcOrderLocalIDType;
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
  end;
  {$IF SizeOf(TThostFtdcExchangeOrderActionErrorField) <> 172}{$MESSAGE Error 'struct TThostFtdcExchangeOrderActionErrorField size mismatch: expect 172'}{$IFEND}

  PThostFtdcExchangeTradeField = ^TThostFtdcExchangeTradeField;
  TThostFtdcExchangeTradeField = record
    ExchangeID: TThostFtdcExchangeIDType;
    TradeID: TThostFtdcTradeIDType;
    Direction: TThostFtdcDirectionType;
    OrderSysID: TThostFtdcOrderSysIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    TradingRole: TThostFtdcTradingRoleType;
    reserve1: TThostFtdcOldExchangeInstIDType;
    OffsetFlag: TThostFtdcOffsetFlagType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    Price: TThostFtdcPriceType;
    Volume: TThostFtdcVolumeType;
    TradeDate: TThostFtdcDateType;
    TradeTime: TThostFtdcTimeType;
    TradeType: TThostFtdcTradeTypeType;
    PriceSource: TThostFtdcPriceSourceType;
    TraderID: TThostFtdcTraderIDType;
    OrderLocalID: TThostFtdcOrderLocalIDType;
    ClearingPartID: TThostFtdcParticipantIDType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    SequenceNo: TThostFtdcSequenceNoType;
    TradeSource: TThostFtdcTradeSourceType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
  end;
  {$IF SizeOf(TThostFtdcExchangeTradeField) <> 304}{$MESSAGE Error 'struct TThostFtdcExchangeTradeField size mismatch: expect 304'}{$IFEND}

  PThostFtdcTradeField = ^TThostFtdcTradeField;
  TThostFtdcTradeField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    OrderRef: TThostFtdcOrderRefType;
    UserID: TThostFtdcUserIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    TradeID: TThostFtdcTradeIDType;
    Direction: TThostFtdcDirectionType;
    OrderSysID: TThostFtdcOrderSysIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    TradingRole: TThostFtdcTradingRoleType;
    reserve2: TThostFtdcOldExchangeInstIDType;
    OffsetFlag: TThostFtdcOffsetFlagType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    Price: TThostFtdcPriceType;
    Volume: TThostFtdcVolumeType;
    TradeDate: TThostFtdcDateType;
    TradeTime: TThostFtdcTimeType;
    TradeType: TThostFtdcTradeTypeType;
    PriceSource: TThostFtdcPriceSourceType;
    TraderID: TThostFtdcTraderIDType;
    OrderLocalID: TThostFtdcOrderLocalIDType;
    ClearingPartID: TThostFtdcParticipantIDType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    SequenceNo: TThostFtdcSequenceNoType;
    TradingDay: TThostFtdcDateType;
    SettlementID: TThostFtdcSettlementIDType;
    BrokerOrderSeq: TThostFtdcSequenceNoType;
    TradeSource: TThostFtdcTradeSourceType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
  end;
  {$IF SizeOf(TThostFtdcTradeField) <> 496}{$MESSAGE Error 'struct TThostFtdcTradeField size mismatch: expect 496'}{$IFEND}

  PThostFtdcUserSessionField = ^TThostFtdcUserSessionField;
  TThostFtdcUserSessionField = record
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    LoginDate: TThostFtdcDateType;
    LoginTime: TThostFtdcTimeType;
    reserve1: TThostFtdcOldIPAddressType;
    UserProductInfo: TThostFtdcProductInfoType;
    InterfaceProductInfo: TThostFtdcProductInfoType;
    ProtocolInfo: TThostFtdcProtocolInfoType;
    MacAddress: TThostFtdcMacAddressType;
    LoginRemark: TThostFtdcLoginRemarkType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcUserSessionField) <> 192}{$MESSAGE Error 'struct TThostFtdcUserSessionField size mismatch: expect 192'}{$IFEND}

  PThostFtdcQryMaxOrderVolumeField = ^TThostFtdcQryMaxOrderVolumeField;
  TThostFtdcQryMaxOrderVolumeField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    Direction: TThostFtdcDirectionType;
    OffsetFlag: TThostFtdcOffsetFlagType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    MaxVolume: TThostFtdcVolumeType;
    ExchangeID: TThostFtdcExchangeIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryMaxOrderVolumeField) <> 172}{$MESSAGE Error 'struct TThostFtdcQryMaxOrderVolumeField size mismatch: expect 172'}{$IFEND}

  PThostFtdcSettlementInfoConfirmField = ^TThostFtdcSettlementInfoConfirmField;
  TThostFtdcSettlementInfoConfirmField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ConfirmDate: TThostFtdcDateType;
    ConfirmTime: TThostFtdcTimeType;
    SettlementID: TThostFtdcSettlementIDType;
    AccountID: TThostFtdcAccountIDType;
    CurrencyID: TThostFtdcCurrencyIDType;
  end;
  {$IF SizeOf(TThostFtdcSettlementInfoConfirmField) <> 68}{$MESSAGE Error 'struct TThostFtdcSettlementInfoConfirmField size mismatch: expect 68'}{$IFEND}

  PThostFtdcSyncDepositField = ^TThostFtdcSyncDepositField;
  TThostFtdcSyncDepositField = record
    DepositSeqNo: TThostFtdcDepositSeqNoType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    Deposit: TThostFtdcMoneyType;
    IsForce: TThostFtdcBoolType;
    CurrencyID: TThostFtdcCurrencyIDType;
    IsFromSopt: TThostFtdcBoolType;
    TradingPassword: TThostFtdcPasswordType;
    IsSecAgentTranfer: TThostFtdcBoolType;
  end;
  {$IF SizeOf(TThostFtdcSyncDepositField) <> 112}{$MESSAGE Error 'struct TThostFtdcSyncDepositField size mismatch: expect 112'}{$IFEND}

  PThostFtdcSyncFundMortgageField = ^TThostFtdcSyncFundMortgageField;
  TThostFtdcSyncFundMortgageField = record
    MortgageSeqNo: TThostFtdcDepositSeqNoType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    FromCurrencyID: TThostFtdcCurrencyIDType;
    MortgageAmount: TThostFtdcMoneyType;
    ToCurrencyID: TThostFtdcCurrencyIDType;
  end;
  {$IF SizeOf(TThostFtdcSyncFundMortgageField) <> 64}{$MESSAGE Error 'struct TThostFtdcSyncFundMortgageField size mismatch: expect 64'}{$IFEND}

  PThostFtdcBrokerSyncField = ^TThostFtdcBrokerSyncField;
  TThostFtdcBrokerSyncField = record
    BrokerID: TThostFtdcBrokerIDType;
  end;
  {$IF SizeOf(TThostFtdcBrokerSyncField) <> 11}{$MESSAGE Error 'struct TThostFtdcBrokerSyncField size mismatch: expect 11'}{$IFEND}

  PThostFtdcSyncingInvestorField = ^TThostFtdcSyncingInvestorField;
  TThostFtdcSyncingInvestorField = record
    InvestorID: TThostFtdcInvestorIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorGroupID: TThostFtdcInvestorIDType;
    InvestorName: TThostFtdcPartyNameType;
    IdentifiedCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    IsActive: TThostFtdcBoolType;
    Telephone: TThostFtdcTelephoneType;
    Address: TThostFtdcAddressType;
    OpenDate: TThostFtdcDateType;
    Mobile: TThostFtdcMobileType;
    CommModelID: TThostFtdcInvestorIDType;
    MarginModelID: TThostFtdcInvestorIDType;
    IsOrderFreq: TThostFtdcEnumBoolType;
    IsOpenVolLimit: TThostFtdcEnumBoolType;
  end;
  {$IF SizeOf(TThostFtdcSyncingInvestorField) <> 396}{$MESSAGE Error 'struct TThostFtdcSyncingInvestorField size mismatch: expect 396'}{$IFEND}

  PThostFtdcSyncingTradingCodeField = ^TThostFtdcSyncingTradingCodeField;
  TThostFtdcSyncingTradingCodeField = record
    InvestorID: TThostFtdcInvestorIDType;
    BrokerID: TThostFtdcBrokerIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ClientID: TThostFtdcClientIDType;
    IsActive: TThostFtdcBoolType;
    ClientIDType: TThostFtdcClientIDTypeType;
  end;
  {$IF SizeOf(TThostFtdcSyncingTradingCodeField) <> 52}{$MESSAGE Error 'struct TThostFtdcSyncingTradingCodeField size mismatch: expect 52'}{$IFEND}

  PThostFtdcSyncingInvestorGroupField = ^TThostFtdcSyncingInvestorGroupField;
  TThostFtdcSyncingInvestorGroupField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorGroupID: TThostFtdcInvestorIDType;
    InvestorGroupName: TThostFtdcInvestorGroupNameType;
  end;
  {$IF SizeOf(TThostFtdcSyncingInvestorGroupField) <> 65}{$MESSAGE Error 'struct TThostFtdcSyncingInvestorGroupField size mismatch: expect 65'}{$IFEND}

  PThostFtdcSyncingTradingAccountField = ^TThostFtdcSyncingTradingAccountField;
  TThostFtdcSyncingTradingAccountField = record
    BrokerID: TThostFtdcBrokerIDType;
    AccountID: TThostFtdcAccountIDType;
    PreMortgage: TThostFtdcMoneyType;
    PreCredit: TThostFtdcMoneyType;
    PreDeposit: TThostFtdcMoneyType;
    PreBalance: TThostFtdcMoneyType;
    PreMargin: TThostFtdcMoneyType;
    InterestBase: TThostFtdcMoneyType;
    Interest: TThostFtdcMoneyType;
    Deposit: TThostFtdcMoneyType;
    Withdraw: TThostFtdcMoneyType;
    FrozenMargin: TThostFtdcMoneyType;
    FrozenCash: TThostFtdcMoneyType;
    FrozenCommission: TThostFtdcMoneyType;
    CurrMargin: TThostFtdcMoneyType;
    CashIn: TThostFtdcMoneyType;
    Commission: TThostFtdcMoneyType;
    CloseProfit: TThostFtdcMoneyType;
    PositionProfit: TThostFtdcMoneyType;
    Balance: TThostFtdcMoneyType;
    Available: TThostFtdcMoneyType;
    WithdrawQuota: TThostFtdcMoneyType;
    Reserve: TThostFtdcMoneyType;
    TradingDay: TThostFtdcDateType;
    SettlementID: TThostFtdcSettlementIDType;
    Credit: TThostFtdcMoneyType;
    Mortgage: TThostFtdcMoneyType;
    ExchangeMargin: TThostFtdcMoneyType;
    DeliveryMargin: TThostFtdcMoneyType;
    ExchangeDeliveryMargin: TThostFtdcMoneyType;
    ReserveBalance: TThostFtdcMoneyType;
    CurrencyID: TThostFtdcCurrencyIDType;
    PreFundMortgageIn: TThostFtdcMoneyType;
    PreFundMortgageOut: TThostFtdcMoneyType;
    FundMortgageIn: TThostFtdcMoneyType;
    FundMortgageOut: TThostFtdcMoneyType;
    FundMortgageAvailable: TThostFtdcMoneyType;
    MortgageableFund: TThostFtdcMoneyType;
    SpecProductMargin: TThostFtdcMoneyType;
    SpecProductFrozenMargin: TThostFtdcMoneyType;
    SpecProductCommission: TThostFtdcMoneyType;
    SpecProductFrozenCommission: TThostFtdcMoneyType;
    SpecProductPositionProfit: TThostFtdcMoneyType;
    SpecProductCloseProfit: TThostFtdcMoneyType;
    SpecProductPositionProfitByAlg: TThostFtdcMoneyType;
    SpecProductExchangeMargin: TThostFtdcMoneyType;
    FrozenSwap: TThostFtdcMoneyType;
    RemainSwap: TThostFtdcMoneyType;
    OptionValue: TThostFtdcMoneyType;
  end;
  {$IF SizeOf(TThostFtdcSyncingTradingAccountField) <> 400}{$MESSAGE Error 'struct TThostFtdcSyncingTradingAccountField size mismatch: expect 400'}{$IFEND}

  PThostFtdcSyncingInvestorPositionField = ^TThostFtdcSyncingInvestorPositionField;
  TThostFtdcSyncingInvestorPositionField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    PosiDirection: TThostFtdcPosiDirectionType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    PositionDate: TThostFtdcPositionDateType;
    YdPosition: TThostFtdcVolumeType;
    Position: TThostFtdcVolumeType;
    LongFrozen: TThostFtdcVolumeType;
    ShortFrozen: TThostFtdcVolumeType;
    LongFrozenAmount: TThostFtdcMoneyType;
    ShortFrozenAmount: TThostFtdcMoneyType;
    OpenVolume: TThostFtdcVolumeType;
    CloseVolume: TThostFtdcVolumeType;
    OpenAmount: TThostFtdcMoneyType;
    CloseAmount: TThostFtdcMoneyType;
    PositionCost: TThostFtdcMoneyType;
    PreMargin: TThostFtdcMoneyType;
    UseMargin: TThostFtdcMoneyType;
    FrozenMargin: TThostFtdcMoneyType;
    FrozenCash: TThostFtdcMoneyType;
    FrozenCommission: TThostFtdcMoneyType;
    CashIn: TThostFtdcMoneyType;
    Commission: TThostFtdcMoneyType;
    CloseProfit: TThostFtdcMoneyType;
    PositionProfit: TThostFtdcMoneyType;
    PreSettlementPrice: TThostFtdcPriceType;
    SettlementPrice: TThostFtdcPriceType;
    TradingDay: TThostFtdcDateType;
    SettlementID: TThostFtdcSettlementIDType;
    OpenCost: TThostFtdcMoneyType;
    ExchangeMargin: TThostFtdcMoneyType;
    CombPosition: TThostFtdcVolumeType;
    CombLongFrozen: TThostFtdcVolumeType;
    CombShortFrozen: TThostFtdcVolumeType;
    CloseProfitByDate: TThostFtdcMoneyType;
    CloseProfitByTrade: TThostFtdcMoneyType;
    TodayPosition: TThostFtdcVolumeType;
    MarginRateByMoney: TThostFtdcRatioType;
    MarginRateByVolume: TThostFtdcRatioType;
    StrikeFrozen: TThostFtdcVolumeType;
    StrikeFrozenAmount: TThostFtdcMoneyType;
    AbandonFrozen: TThostFtdcVolumeType;
    ExchangeID: TThostFtdcExchangeIDType;
    YdStrikeFrozen: TThostFtdcVolumeType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    PositionCostOffset: TThostFtdcMoneyType;
    TasPosition: TThostFtdcVolumeType;
    TasPositionCost: TThostFtdcMoneyType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcSyncingInvestorPositionField) <> 472}{$MESSAGE Error 'struct TThostFtdcSyncingInvestorPositionField size mismatch: expect 472'}{$IFEND}

  PThostFtdcSyncingInstrumentMarginRateField = ^TThostFtdcSyncingInstrumentMarginRateField;
  TThostFtdcSyncingInstrumentMarginRateField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    InvestorRange: TThostFtdcInvestorRangeType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    LongMarginRatioByMoney: TThostFtdcRatioType;
    LongMarginRatioByVolume: TThostFtdcMoneyType;
    ShortMarginRatioByMoney: TThostFtdcRatioType;
    ShortMarginRatioByVolume: TThostFtdcMoneyType;
    IsRelative: TThostFtdcBoolType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcSyncingInstrumentMarginRateField) <> 184}{$MESSAGE Error 'struct TThostFtdcSyncingInstrumentMarginRateField size mismatch: expect 184'}{$IFEND}

  PThostFtdcSyncingInstrumentCommissionRateField = ^TThostFtdcSyncingInstrumentCommissionRateField;
  TThostFtdcSyncingInstrumentCommissionRateField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    InvestorRange: TThostFtdcInvestorRangeType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    OpenRatioByMoney: TThostFtdcRatioType;
    OpenRatioByVolume: TThostFtdcRatioType;
    CloseRatioByMoney: TThostFtdcRatioType;
    CloseRatioByVolume: TThostFtdcRatioType;
    CloseTodayRatioByMoney: TThostFtdcRatioType;
    CloseTodayRatioByVolume: TThostFtdcRatioType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcSyncingInstrumentCommissionRateField) <> 192}{$MESSAGE Error 'struct TThostFtdcSyncingInstrumentCommissionRateField size mismatch: expect 192'}{$IFEND}

  PThostFtdcSyncingInstrumentTradingRightField = ^TThostFtdcSyncingInstrumentTradingRightField;
  TThostFtdcSyncingInstrumentTradingRightField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    InvestorRange: TThostFtdcInvestorRangeType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    TradingRight: TThostFtdcTradingRightType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcSyncingInstrumentTradingRightField) <> 138}{$MESSAGE Error 'struct TThostFtdcSyncingInstrumentTradingRightField size mismatch: expect 138'}{$IFEND}

  PThostFtdcQryOrderField = ^TThostFtdcQryOrderField;
  TThostFtdcQryOrderField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    OrderSysID: TThostFtdcOrderSysIDType;
    InsertTimeStart: TThostFtdcTimeType;
    InsertTimeEnd: TThostFtdcTimeType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryOrderField) <> 201}{$MESSAGE Error 'struct TThostFtdcQryOrderField size mismatch: expect 201'}{$IFEND}

  PThostFtdcQryTradeField = ^TThostFtdcQryTradeField;
  TThostFtdcQryTradeField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    TradeID: TThostFtdcTradeIDType;
    TradeTimeStart: TThostFtdcTimeType;
    TradeTimeEnd: TThostFtdcTimeType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryTradeField) <> 201}{$MESSAGE Error 'struct TThostFtdcQryTradeField size mismatch: expect 201'}{$IFEND}

  PThostFtdcQryInvestorPositionField = ^TThostFtdcQryInvestorPositionField;
  TThostFtdcQryInvestorPositionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryInvestorPositionField) <> 162}{$MESSAGE Error 'struct TThostFtdcQryInvestorPositionField size mismatch: expect 162'}{$IFEND}

  PThostFtdcQryTradingAccountField = ^TThostFtdcQryTradingAccountField;
  TThostFtdcQryTradingAccountField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    CurrencyID: TThostFtdcCurrencyIDType;
    BizType: TThostFtdcBizTypeType;
    AccountID: TThostFtdcAccountIDType;
  end;
  {$IF SizeOf(TThostFtdcQryTradingAccountField) <> 42}{$MESSAGE Error 'struct TThostFtdcQryTradingAccountField size mismatch: expect 42'}{$IFEND}

  PThostFtdcQryInvestorField = ^TThostFtdcQryInvestorField;
  TThostFtdcQryInvestorField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
  end;
  {$IF SizeOf(TThostFtdcQryInvestorField) <> 24}{$MESSAGE Error 'struct TThostFtdcQryInvestorField size mismatch: expect 24'}{$IFEND}

  PThostFtdcQryTradingCodeField = ^TThostFtdcQryTradingCodeField;
  TThostFtdcQryTradingCodeField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ClientID: TThostFtdcClientIDType;
    ClientIDType: TThostFtdcClientIDTypeType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
  end;
  {$IF SizeOf(TThostFtdcQryTradingCodeField) <> 62}{$MESSAGE Error 'struct TThostFtdcQryTradingCodeField size mismatch: expect 62'}{$IFEND}

  PThostFtdcQryInvestorGroupField = ^TThostFtdcQryInvestorGroupField;
  TThostFtdcQryInvestorGroupField = record
    BrokerID: TThostFtdcBrokerIDType;
  end;
  {$IF SizeOf(TThostFtdcQryInvestorGroupField) <> 11}{$MESSAGE Error 'struct TThostFtdcQryInvestorGroupField size mismatch: expect 11'}{$IFEND}

  PThostFtdcQryInstrumentMarginRateField = ^TThostFtdcQryInstrumentMarginRateField;
  TThostFtdcQryInstrumentMarginRateField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    ExchangeID: TThostFtdcExchangeIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryInstrumentMarginRateField) <> 163}{$MESSAGE Error 'struct TThostFtdcQryInstrumentMarginRateField size mismatch: expect 163'}{$IFEND}

  PThostFtdcQryInstrumentCommissionRateField = ^TThostFtdcQryInstrumentCommissionRateField;
  TThostFtdcQryInstrumentCommissionRateField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryInstrumentCommissionRateField) <> 162}{$MESSAGE Error 'struct TThostFtdcQryInstrumentCommissionRateField size mismatch: expect 162'}{$IFEND}

  PThostFtdcQryInstrumentTradingRightField = ^TThostFtdcQryInstrumentTradingRightField;
  TThostFtdcQryInstrumentTradingRightField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryInstrumentTradingRightField) <> 136}{$MESSAGE Error 'struct TThostFtdcQryInstrumentTradingRightField size mismatch: expect 136'}{$IFEND}

  PThostFtdcQryBrokerField = ^TThostFtdcQryBrokerField;
  TThostFtdcQryBrokerField = record
    BrokerID: TThostFtdcBrokerIDType;
  end;
  {$IF SizeOf(TThostFtdcQryBrokerField) <> 11}{$MESSAGE Error 'struct TThostFtdcQryBrokerField size mismatch: expect 11'}{$IFEND}

  PThostFtdcQryTraderField = ^TThostFtdcQryTraderField;
  TThostFtdcQryTraderField = record
    ExchangeID: TThostFtdcExchangeIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    TraderID: TThostFtdcTraderIDType;
  end;
  {$IF SizeOf(TThostFtdcQryTraderField) <> 41}{$MESSAGE Error 'struct TThostFtdcQryTraderField size mismatch: expect 41'}{$IFEND}

  PThostFtdcQrySuperUserFunctionField = ^TThostFtdcQrySuperUserFunctionField;
  TThostFtdcQrySuperUserFunctionField = record
    UserID: TThostFtdcUserIDType;
  end;
  {$IF SizeOf(TThostFtdcQrySuperUserFunctionField) <> 16}{$MESSAGE Error 'struct TThostFtdcQrySuperUserFunctionField size mismatch: expect 16'}{$IFEND}

  PThostFtdcQryUserSessionField = ^TThostFtdcQryUserSessionField;
  TThostFtdcQryUserSessionField = record
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
  end;
  {$IF SizeOf(TThostFtdcQryUserSessionField) <> 36}{$MESSAGE Error 'struct TThostFtdcQryUserSessionField size mismatch: expect 36'}{$IFEND}

  PThostFtdcQryPartBrokerField = ^TThostFtdcQryPartBrokerField;
  TThostFtdcQryPartBrokerField = record
    ExchangeID: TThostFtdcExchangeIDType;
    BrokerID: TThostFtdcBrokerIDType;
    ParticipantID: TThostFtdcParticipantIDType;
  end;
  {$IF SizeOf(TThostFtdcQryPartBrokerField) <> 31}{$MESSAGE Error 'struct TThostFtdcQryPartBrokerField size mismatch: expect 31'}{$IFEND}

  PThostFtdcQryFrontStatusField = ^TThostFtdcQryFrontStatusField;
  TThostFtdcQryFrontStatusField = record
    FrontID: TThostFtdcFrontIDType;
  end;
  {$IF SizeOf(TThostFtdcQryFrontStatusField) <> 4}{$MESSAGE Error 'struct TThostFtdcQryFrontStatusField size mismatch: expect 4'}{$IFEND}

  PThostFtdcQryExchangeOrderField = ^TThostFtdcQryExchangeOrderField;
  TThostFtdcQryExchangeOrderField = record
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    reserve1: TThostFtdcOldExchangeInstIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    TraderID: TThostFtdcTraderIDType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
  end;
  {$IF SizeOf(TThostFtdcQryExchangeOrderField) <> 164}{$MESSAGE Error 'struct TThostFtdcQryExchangeOrderField size mismatch: expect 164'}{$IFEND}

  PThostFtdcQryOrderActionField = ^TThostFtdcQryOrderActionField;
  TThostFtdcQryOrderActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ExchangeID: TThostFtdcExchangeIDType;
  end;
  {$IF SizeOf(TThostFtdcQryOrderActionField) <> 33}{$MESSAGE Error 'struct TThostFtdcQryOrderActionField size mismatch: expect 33'}{$IFEND}

  PThostFtdcQryExchangeOrderActionField = ^TThostFtdcQryExchangeOrderActionField;
  TThostFtdcQryExchangeOrderActionField = record
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    TraderID: TThostFtdcTraderIDType;
  end;
  {$IF SizeOf(TThostFtdcQryExchangeOrderActionField) <> 52}{$MESSAGE Error 'struct TThostFtdcQryExchangeOrderActionField size mismatch: expect 52'}{$IFEND}

  PThostFtdcQrySuperUserField = ^TThostFtdcQrySuperUserField;
  TThostFtdcQrySuperUserField = record
    UserID: TThostFtdcUserIDType;
  end;
  {$IF SizeOf(TThostFtdcQrySuperUserField) <> 16}{$MESSAGE Error 'struct TThostFtdcQrySuperUserField size mismatch: expect 16'}{$IFEND}

  PThostFtdcQryExchangeField = ^TThostFtdcQryExchangeField;
  TThostFtdcQryExchangeField = record
    ExchangeID: TThostFtdcExchangeIDType;
  end;
  {$IF SizeOf(TThostFtdcQryExchangeField) <> 9}{$MESSAGE Error 'struct TThostFtdcQryExchangeField size mismatch: expect 9'}{$IFEND}

  PThostFtdcQryProductField = ^TThostFtdcQryProductField;
  TThostFtdcQryProductField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    ProductClass: TThostFtdcProductClassType;
    ExchangeID: TThostFtdcExchangeIDType;
    ProductID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryProductField) <> 122}{$MESSAGE Error 'struct TThostFtdcQryProductField size mismatch: expect 122'}{$IFEND}

  PThostFtdcQryInstrumentField = ^TThostFtdcQryInstrumentField;
  TThostFtdcQryInstrumentField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    reserve2: TThostFtdcOldExchangeInstIDType;
    reserve3: TThostFtdcOldInstrumentIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
    ProductID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryInstrumentField) <> 345}{$MESSAGE Error 'struct TThostFtdcQryInstrumentField size mismatch: expect 345'}{$IFEND}

  PThostFtdcQryDepthMarketDataField = ^TThostFtdcQryDepthMarketDataField;
  TThostFtdcQryDepthMarketDataField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    ProductClass: TThostFtdcProductClassType;
  end;
  {$IF SizeOf(TThostFtdcQryDepthMarketDataField) <> 122}{$MESSAGE Error 'struct TThostFtdcQryDepthMarketDataField size mismatch: expect 122'}{$IFEND}

  PThostFtdcQryBrokerUserField = ^TThostFtdcQryBrokerUserField;
  TThostFtdcQryBrokerUserField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
  end;
  {$IF SizeOf(TThostFtdcQryBrokerUserField) <> 27}{$MESSAGE Error 'struct TThostFtdcQryBrokerUserField size mismatch: expect 27'}{$IFEND}

  PThostFtdcQryBrokerUserFunctionField = ^TThostFtdcQryBrokerUserFunctionField;
  TThostFtdcQryBrokerUserFunctionField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
  end;
  {$IF SizeOf(TThostFtdcQryBrokerUserFunctionField) <> 27}{$MESSAGE Error 'struct TThostFtdcQryBrokerUserFunctionField size mismatch: expect 27'}{$IFEND}

  PThostFtdcQryTraderOfferField = ^TThostFtdcQryTraderOfferField;
  TThostFtdcQryTraderOfferField = record
    ExchangeID: TThostFtdcExchangeIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    TraderID: TThostFtdcTraderIDType;
  end;
  {$IF SizeOf(TThostFtdcQryTraderOfferField) <> 41}{$MESSAGE Error 'struct TThostFtdcQryTraderOfferField size mismatch: expect 41'}{$IFEND}

  PThostFtdcQrySyncDepositField = ^TThostFtdcQrySyncDepositField;
  TThostFtdcQrySyncDepositField = record
    BrokerID: TThostFtdcBrokerIDType;
    DepositSeqNo: TThostFtdcDepositSeqNoType;
  end;
  {$IF SizeOf(TThostFtdcQrySyncDepositField) <> 26}{$MESSAGE Error 'struct TThostFtdcQrySyncDepositField size mismatch: expect 26'}{$IFEND}

  PThostFtdcQrySettlementInfoField = ^TThostFtdcQrySettlementInfoField;
  TThostFtdcQrySettlementInfoField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    TradingDay: TThostFtdcDateType;
    AccountID: TThostFtdcAccountIDType;
    CurrencyID: TThostFtdcCurrencyIDType;
  end;
  {$IF SizeOf(TThostFtdcQrySettlementInfoField) <> 50}{$MESSAGE Error 'struct TThostFtdcQrySettlementInfoField size mismatch: expect 50'}{$IFEND}

  PThostFtdcQryExchangeMarginRateField = ^TThostFtdcQryExchangeMarginRateField;
  TThostFtdcQryExchangeMarginRateField = record
    BrokerID: TThostFtdcBrokerIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    ExchangeID: TThostFtdcExchangeIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryExchangeMarginRateField) <> 133}{$MESSAGE Error 'struct TThostFtdcQryExchangeMarginRateField size mismatch: expect 133'}{$IFEND}

  PThostFtdcQryExchangeMarginRateAdjustField = ^TThostFtdcQryExchangeMarginRateAdjustField;
  TThostFtdcQryExchangeMarginRateAdjustField = record
    BrokerID: TThostFtdcBrokerIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryExchangeMarginRateAdjustField) <> 124}{$MESSAGE Error 'struct TThostFtdcQryExchangeMarginRateAdjustField size mismatch: expect 124'}{$IFEND}

  PThostFtdcQryExchangeRateField = ^TThostFtdcQryExchangeRateField;
  TThostFtdcQryExchangeRateField = record
    BrokerID: TThostFtdcBrokerIDType;
    FromCurrencyID: TThostFtdcCurrencyIDType;
    ToCurrencyID: TThostFtdcCurrencyIDType;
  end;
  {$IF SizeOf(TThostFtdcQryExchangeRateField) <> 19}{$MESSAGE Error 'struct TThostFtdcQryExchangeRateField size mismatch: expect 19'}{$IFEND}

  PThostFtdcQrySyncFundMortgageField = ^TThostFtdcQrySyncFundMortgageField;
  TThostFtdcQrySyncFundMortgageField = record
    BrokerID: TThostFtdcBrokerIDType;
    MortgageSeqNo: TThostFtdcDepositSeqNoType;
  end;
  {$IF SizeOf(TThostFtdcQrySyncFundMortgageField) <> 26}{$MESSAGE Error 'struct TThostFtdcQrySyncFundMortgageField size mismatch: expect 26'}{$IFEND}

  PThostFtdcQryHisOrderField = ^TThostFtdcQryHisOrderField;
  TThostFtdcQryHisOrderField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    OrderSysID: TThostFtdcOrderSysIDType;
    InsertTimeStart: TThostFtdcTimeType;
    InsertTimeEnd: TThostFtdcTimeType;
    TradingDay: TThostFtdcDateType;
    SettlementID: TThostFtdcSettlementIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryHisOrderField) <> 200}{$MESSAGE Error 'struct TThostFtdcQryHisOrderField size mismatch: expect 200'}{$IFEND}

  PThostFtdcOptionInstrMiniMarginField = ^TThostFtdcOptionInstrMiniMarginField;
  TThostFtdcOptionInstrMiniMarginField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    InvestorRange: TThostFtdcInvestorRangeType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    MinMargin: TThostFtdcMoneyType;
    ValueMethod: TThostFtdcValueMethodType;
    IsRelative: TThostFtdcBoolType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcOptionInstrMiniMarginField) <> 160}{$MESSAGE Error 'struct TThostFtdcOptionInstrMiniMarginField size mismatch: expect 160'}{$IFEND}

  PThostFtdcOptionInstrMarginAdjustField = ^TThostFtdcOptionInstrMarginAdjustField;
  TThostFtdcOptionInstrMarginAdjustField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    InvestorRange: TThostFtdcInvestorRangeType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    SShortMarginRatioByMoney: TThostFtdcRatioType;
    SShortMarginRatioByVolume: TThostFtdcMoneyType;
    HShortMarginRatioByMoney: TThostFtdcRatioType;
    HShortMarginRatioByVolume: TThostFtdcMoneyType;
    AShortMarginRatioByMoney: TThostFtdcRatioType;
    AShortMarginRatioByVolume: TThostFtdcMoneyType;
    IsRelative: TThostFtdcBoolType;
    MShortMarginRatioByMoney: TThostFtdcRatioType;
    MShortMarginRatioByVolume: TThostFtdcMoneyType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcOptionInstrMarginAdjustField) <> 216}{$MESSAGE Error 'struct TThostFtdcOptionInstrMarginAdjustField size mismatch: expect 216'}{$IFEND}

  PThostFtdcOptionInstrCommRateField = ^TThostFtdcOptionInstrCommRateField;
  TThostFtdcOptionInstrCommRateField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    InvestorRange: TThostFtdcInvestorRangeType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    OpenRatioByMoney: TThostFtdcRatioType;
    OpenRatioByVolume: TThostFtdcRatioType;
    CloseRatioByMoney: TThostFtdcRatioType;
    CloseRatioByVolume: TThostFtdcRatioType;
    CloseTodayRatioByMoney: TThostFtdcRatioType;
    CloseTodayRatioByVolume: TThostFtdcRatioType;
    StrikeRatioByMoney: TThostFtdcRatioType;
    StrikeRatioByVolume: TThostFtdcRatioType;
    ExchangeID: TThostFtdcExchangeIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcOptionInstrCommRateField) <> 232}{$MESSAGE Error 'struct TThostFtdcOptionInstrCommRateField size mismatch: expect 232'}{$IFEND}

  PThostFtdcOptionInstrTradeCostField = ^TThostFtdcOptionInstrTradeCostField;
  TThostFtdcOptionInstrTradeCostField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    FixedMargin: TThostFtdcMoneyType;
    MiniMargin: TThostFtdcMoneyType;
    Royalty: TThostFtdcMoneyType;
    ExchFixedMargin: TThostFtdcMoneyType;
    ExchMiniMargin: TThostFtdcMoneyType;
    ExchangeID: TThostFtdcExchangeIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcOptionInstrTradeCostField) <> 208}{$MESSAGE Error 'struct TThostFtdcOptionInstrTradeCostField size mismatch: expect 208'}{$IFEND}

  PThostFtdcQryOptionInstrTradeCostField = ^TThostFtdcQryOptionInstrTradeCostField;
  TThostFtdcQryOptionInstrTradeCostField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    InputPrice: TThostFtdcPriceType;
    UnderlyingPrice: TThostFtdcPriceType;
    ExchangeID: TThostFtdcExchangeIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryOptionInstrTradeCostField) <> 184}{$MESSAGE Error 'struct TThostFtdcQryOptionInstrTradeCostField size mismatch: expect 184'}{$IFEND}

  PThostFtdcQryOptionInstrCommRateField = ^TThostFtdcQryOptionInstrCommRateField;
  TThostFtdcQryOptionInstrCommRateField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryOptionInstrCommRateField) <> 162}{$MESSAGE Error 'struct TThostFtdcQryOptionInstrCommRateField size mismatch: expect 162'}{$IFEND}

  PThostFtdcIndexPriceField = ^TThostFtdcIndexPriceField;
  TThostFtdcIndexPriceField = record
    BrokerID: TThostFtdcBrokerIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ClosePrice: TThostFtdcPriceType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcIndexPriceField) <> 144}{$MESSAGE Error 'struct TThostFtdcIndexPriceField size mismatch: expect 144'}{$IFEND}

  PThostFtdcInputExecOrderField = ^TThostFtdcInputExecOrderField;
  TThostFtdcInputExecOrderField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ExecOrderRef: TThostFtdcOrderRefType;
    UserID: TThostFtdcUserIDType;
    Volume: TThostFtdcVolumeType;
    RequestID: TThostFtdcRequestIDType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    OffsetFlag: TThostFtdcOffsetFlagType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    ActionType: TThostFtdcActionTypeType;
    PosiDirection: TThostFtdcPosiDirectionType;
    ReservePositionFlag: TThostFtdcExecOrderPositionFlagType;
    CloseFlag: TThostFtdcExecOrderCloseFlagType;
    ExchangeID: TThostFtdcExchangeIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    AccountID: TThostFtdcAccountIDType;
    CurrencyID: TThostFtdcCurrencyIDType;
    ClientID: TThostFtdcClientIDType;
    reserve2: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    InstrumentID: TThostFtdcInstrumentIDType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcInputExecOrderField) <> 324}{$MESSAGE Error 'struct TThostFtdcInputExecOrderField size mismatch: expect 324'}{$IFEND}

  PThostFtdcInputExecOrderActionField = ^TThostFtdcInputExecOrderActionField;
  TThostFtdcInputExecOrderActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ExecOrderActionRef: TThostFtdcOrderActionRefType;
    ExecOrderRef: TThostFtdcOrderRefType;
    RequestID: TThostFtdcRequestIDType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ExecOrderSysID: TThostFtdcExecOrderSysIDType;
    ActionFlag: TThostFtdcActionFlagType;
    UserID: TThostFtdcUserIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    reserve2: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    InstrumentID: TThostFtdcInstrumentIDType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcInputExecOrderActionField) <> 304}{$MESSAGE Error 'struct TThostFtdcInputExecOrderActionField size mismatch: expect 304'}{$IFEND}

  PThostFtdcExecOrderField = ^TThostFtdcExecOrderField;
  TThostFtdcExecOrderField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ExecOrderRef: TThostFtdcOrderRefType;
    UserID: TThostFtdcUserIDType;
    Volume: TThostFtdcVolumeType;
    RequestID: TThostFtdcRequestIDType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    OffsetFlag: TThostFtdcOffsetFlagType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    ActionType: TThostFtdcActionTypeType;
    PosiDirection: TThostFtdcPosiDirectionType;
    ReservePositionFlag: TThostFtdcExecOrderPositionFlagType;
    CloseFlag: TThostFtdcExecOrderCloseFlagType;
    ExecOrderLocalID: TThostFtdcOrderLocalIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    reserve2: TThostFtdcOldExchangeInstIDType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    OrderSubmitStatus: TThostFtdcOrderSubmitStatusType;
    NotifySequence: TThostFtdcSequenceNoType;
    TradingDay: TThostFtdcDateType;
    SettlementID: TThostFtdcSettlementIDType;
    ExecOrderSysID: TThostFtdcExecOrderSysIDType;
    InsertDate: TThostFtdcDateType;
    InsertTime: TThostFtdcTimeType;
    CancelTime: TThostFtdcTimeType;
    ExecResult: TThostFtdcExecResultType;
    ClearingPartID: TThostFtdcParticipantIDType;
    SequenceNo: TThostFtdcSequenceNoType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    UserProductInfo: TThostFtdcProductInfoType;
    StatusMsg: TThostFtdcErrorMsgType;
    ActiveUserID: TThostFtdcUserIDType;
    BrokerExecOrderSeq: TThostFtdcSequenceNoType;
    BranchID: TThostFtdcBranchIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    AccountID: TThostFtdcAccountIDType;
    CurrencyID: TThostFtdcCurrencyIDType;
    reserve3: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    InstrumentID: TThostFtdcInstrumentIDType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcExecOrderField) <> 704}{$MESSAGE Error 'struct TThostFtdcExecOrderField size mismatch: expect 704'}{$IFEND}

  PThostFtdcExecOrderActionField = ^TThostFtdcExecOrderActionField;
  TThostFtdcExecOrderActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ExecOrderActionRef: TThostFtdcOrderActionRefType;
    ExecOrderRef: TThostFtdcOrderRefType;
    RequestID: TThostFtdcRequestIDType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ExecOrderSysID: TThostFtdcExecOrderSysIDType;
    ActionFlag: TThostFtdcActionFlagType;
    ActionDate: TThostFtdcDateType;
    ActionTime: TThostFtdcTimeType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    ExecOrderLocalID: TThostFtdcOrderLocalIDType;
    ActionLocalID: TThostFtdcOrderLocalIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    OrderActionStatus: TThostFtdcOrderActionStatusType;
    UserID: TThostFtdcUserIDType;
    ActionType: TThostFtdcActionTypeType;
    StatusMsg: TThostFtdcErrorMsgType;
    reserve1: TThostFtdcOldInstrumentIDType;
    BranchID: TThostFtdcBranchIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    reserve2: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    InstrumentID: TThostFtdcInstrumentIDType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcExecOrderActionField) <> 508}{$MESSAGE Error 'struct TThostFtdcExecOrderActionField size mismatch: expect 508'}{$IFEND}

  PThostFtdcQryExecOrderField = ^TThostFtdcQryExecOrderField;
  TThostFtdcQryExecOrderField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ExecOrderSysID: TThostFtdcExecOrderSysIDType;
    InsertTimeStart: TThostFtdcTimeType;
    InsertTimeEnd: TThostFtdcTimeType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryExecOrderField) <> 184}{$MESSAGE Error 'struct TThostFtdcQryExecOrderField size mismatch: expect 184'}{$IFEND}

  PThostFtdcExchangeExecOrderField = ^TThostFtdcExchangeExecOrderField;
  TThostFtdcExchangeExecOrderField = record
    Volume: TThostFtdcVolumeType;
    RequestID: TThostFtdcRequestIDType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    OffsetFlag: TThostFtdcOffsetFlagType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    ActionType: TThostFtdcActionTypeType;
    PosiDirection: TThostFtdcPosiDirectionType;
    ReservePositionFlag: TThostFtdcExecOrderPositionFlagType;
    CloseFlag: TThostFtdcExecOrderCloseFlagType;
    ExecOrderLocalID: TThostFtdcOrderLocalIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    reserve1: TThostFtdcOldExchangeInstIDType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    OrderSubmitStatus: TThostFtdcOrderSubmitStatusType;
    NotifySequence: TThostFtdcSequenceNoType;
    TradingDay: TThostFtdcDateType;
    SettlementID: TThostFtdcSettlementIDType;
    ExecOrderSysID: TThostFtdcExecOrderSysIDType;
    InsertDate: TThostFtdcDateType;
    InsertTime: TThostFtdcTimeType;
    CancelTime: TThostFtdcTimeType;
    ExecResult: TThostFtdcExecResultType;
    ClearingPartID: TThostFtdcParticipantIDType;
    SequenceNo: TThostFtdcSequenceNoType;
    BranchID: TThostFtdcBranchIDType;
    reserve2: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcExchangeExecOrderField) <> 384}{$MESSAGE Error 'struct TThostFtdcExchangeExecOrderField size mismatch: expect 384'}{$IFEND}

  PThostFtdcQryExchangeExecOrderField = ^TThostFtdcQryExchangeExecOrderField;
  TThostFtdcQryExchangeExecOrderField = record
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    reserve1: TThostFtdcOldExchangeInstIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    TraderID: TThostFtdcTraderIDType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
  end;
  {$IF SizeOf(TThostFtdcQryExchangeExecOrderField) <> 164}{$MESSAGE Error 'struct TThostFtdcQryExchangeExecOrderField size mismatch: expect 164'}{$IFEND}

  PThostFtdcQryExecOrderActionField = ^TThostFtdcQryExecOrderActionField;
  TThostFtdcQryExecOrderActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ExchangeID: TThostFtdcExchangeIDType;
  end;
  {$IF SizeOf(TThostFtdcQryExecOrderActionField) <> 33}{$MESSAGE Error 'struct TThostFtdcQryExecOrderActionField size mismatch: expect 33'}{$IFEND}

  PThostFtdcExchangeExecOrderActionField = ^TThostFtdcExchangeExecOrderActionField;
  TThostFtdcExchangeExecOrderActionField = record
    ExchangeID: TThostFtdcExchangeIDType;
    ExecOrderSysID: TThostFtdcExecOrderSysIDType;
    ActionFlag: TThostFtdcActionFlagType;
    ActionDate: TThostFtdcDateType;
    ActionTime: TThostFtdcTimeType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    ExecOrderLocalID: TThostFtdcOrderLocalIDType;
    ActionLocalID: TThostFtdcOrderLocalIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    OrderActionStatus: TThostFtdcOrderActionStatusType;
    UserID: TThostFtdcUserIDType;
    ActionType: TThostFtdcActionTypeType;
    BranchID: TThostFtdcBranchIDType;
    reserve1: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    reserve2: TThostFtdcOldExchangeInstIDType;
    Volume: TThostFtdcVolumeType;
    IPAddress: TThostFtdcIPAddressType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
  end;
  {$IF SizeOf(TThostFtdcExchangeExecOrderActionField) <> 360}{$MESSAGE Error 'struct TThostFtdcExchangeExecOrderActionField size mismatch: expect 360'}{$IFEND}

  PThostFtdcQryExchangeExecOrderActionField = ^TThostFtdcQryExchangeExecOrderActionField;
  TThostFtdcQryExchangeExecOrderActionField = record
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    TraderID: TThostFtdcTraderIDType;
  end;
  {$IF SizeOf(TThostFtdcQryExchangeExecOrderActionField) <> 52}{$MESSAGE Error 'struct TThostFtdcQryExchangeExecOrderActionField size mismatch: expect 52'}{$IFEND}

  PThostFtdcErrExecOrderField = ^TThostFtdcErrExecOrderField;
  TThostFtdcErrExecOrderField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ExecOrderRef: TThostFtdcOrderRefType;
    UserID: TThostFtdcUserIDType;
    Volume: TThostFtdcVolumeType;
    RequestID: TThostFtdcRequestIDType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    OffsetFlag: TThostFtdcOffsetFlagType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    ActionType: TThostFtdcActionTypeType;
    PosiDirection: TThostFtdcPosiDirectionType;
    ReservePositionFlag: TThostFtdcExecOrderPositionFlagType;
    CloseFlag: TThostFtdcExecOrderCloseFlagType;
    ExchangeID: TThostFtdcExchangeIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    AccountID: TThostFtdcAccountIDType;
    CurrencyID: TThostFtdcCurrencyIDType;
    ClientID: TThostFtdcClientIDType;
    reserve2: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
    InstrumentID: TThostFtdcInstrumentIDType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcErrExecOrderField) <> 412}{$MESSAGE Error 'struct TThostFtdcErrExecOrderField size mismatch: expect 412'}{$IFEND}

  PThostFtdcQryErrExecOrderField = ^TThostFtdcQryErrExecOrderField;
  TThostFtdcQryErrExecOrderField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
  end;
  {$IF SizeOf(TThostFtdcQryErrExecOrderField) <> 24}{$MESSAGE Error 'struct TThostFtdcQryErrExecOrderField size mismatch: expect 24'}{$IFEND}

  PThostFtdcErrExecOrderActionField = ^TThostFtdcErrExecOrderActionField;
  TThostFtdcErrExecOrderActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ExecOrderActionRef: TThostFtdcOrderActionRefType;
    ExecOrderRef: TThostFtdcOrderRefType;
    RequestID: TThostFtdcRequestIDType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ExecOrderSysID: TThostFtdcExecOrderSysIDType;
    ActionFlag: TThostFtdcActionFlagType;
    UserID: TThostFtdcUserIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    reserve2: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
    InstrumentID: TThostFtdcInstrumentIDType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcErrExecOrderActionField) <> 388}{$MESSAGE Error 'struct TThostFtdcErrExecOrderActionField size mismatch: expect 388'}{$IFEND}

  PThostFtdcQryErrExecOrderActionField = ^TThostFtdcQryErrExecOrderActionField;
  TThostFtdcQryErrExecOrderActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
  end;
  {$IF SizeOf(TThostFtdcQryErrExecOrderActionField) <> 24}{$MESSAGE Error 'struct TThostFtdcQryErrExecOrderActionField size mismatch: expect 24'}{$IFEND}

  PThostFtdcOptionInstrTradingRightField = ^TThostFtdcOptionInstrTradingRightField;
  TThostFtdcOptionInstrTradingRightField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    InvestorRange: TThostFtdcInvestorRangeType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    Direction: TThostFtdcDirectionType;
    TradingRight: TThostFtdcTradingRightType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcOptionInstrTradingRightField) <> 139}{$MESSAGE Error 'struct TThostFtdcOptionInstrTradingRightField size mismatch: expect 139'}{$IFEND}

  PThostFtdcQryOptionInstrTradingRightField = ^TThostFtdcQryOptionInstrTradingRightField;
  TThostFtdcQryOptionInstrTradingRightField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    Direction: TThostFtdcDirectionType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryOptionInstrTradingRightField) <> 137}{$MESSAGE Error 'struct TThostFtdcQryOptionInstrTradingRightField size mismatch: expect 137'}{$IFEND}

  PThostFtdcInputForQuoteField = ^TThostFtdcInputForQuoteField;
  TThostFtdcInputForQuoteField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ForQuoteRef: TThostFtdcOrderRefType;
    UserID: TThostFtdcUserIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    reserve2: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    InstrumentID: TThostFtdcInstrumentIDType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcInputForQuoteField) <> 261}{$MESSAGE Error 'struct TThostFtdcInputForQuoteField size mismatch: expect 261'}{$IFEND}

  PThostFtdcForQuoteField = ^TThostFtdcForQuoteField;
  TThostFtdcForQuoteField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ForQuoteRef: TThostFtdcOrderRefType;
    UserID: TThostFtdcUserIDType;
    ForQuoteLocalID: TThostFtdcOrderLocalIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    reserve2: TThostFtdcOldExchangeInstIDType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    InsertDate: TThostFtdcDateType;
    InsertTime: TThostFtdcTimeType;
    ForQuoteStatus: TThostFtdcForQuoteStatusType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    StatusMsg: TThostFtdcErrorMsgType;
    ActiveUserID: TThostFtdcUserIDType;
    BrokerForQutoSeq: TThostFtdcSequenceNoType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    reserve3: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    InstrumentID: TThostFtdcInstrumentIDType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcForQuoteField) <> 568}{$MESSAGE Error 'struct TThostFtdcForQuoteField size mismatch: expect 568'}{$IFEND}

  PThostFtdcQryForQuoteField = ^TThostFtdcQryForQuoteField;
  TThostFtdcQryForQuoteField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    InsertTimeStart: TThostFtdcTimeType;
    InsertTimeEnd: TThostFtdcTimeType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryForQuoteField) <> 180}{$MESSAGE Error 'struct TThostFtdcQryForQuoteField size mismatch: expect 180'}{$IFEND}

  PThostFtdcExchangeForQuoteField = ^TThostFtdcExchangeForQuoteField;
  TThostFtdcExchangeForQuoteField = record
    ForQuoteLocalID: TThostFtdcOrderLocalIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    reserve1: TThostFtdcOldExchangeInstIDType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    InsertDate: TThostFtdcDateType;
    InsertTime: TThostFtdcTimeType;
    ForQuoteStatus: TThostFtdcForQuoteStatusType;
    reserve2: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcExchangeForQuoteField) <> 272}{$MESSAGE Error 'struct TThostFtdcExchangeForQuoteField size mismatch: expect 272'}{$IFEND}

  PThostFtdcQryExchangeForQuoteField = ^TThostFtdcQryExchangeForQuoteField;
  TThostFtdcQryExchangeForQuoteField = record
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    reserve1: TThostFtdcOldExchangeInstIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    TraderID: TThostFtdcTraderIDType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
  end;
  {$IF SizeOf(TThostFtdcQryExchangeForQuoteField) <> 164}{$MESSAGE Error 'struct TThostFtdcQryExchangeForQuoteField size mismatch: expect 164'}{$IFEND}

  PThostFtdcInputQuoteField = ^TThostFtdcInputQuoteField;
  TThostFtdcInputQuoteField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    QuoteRef: TThostFtdcOrderRefType;
    UserID: TThostFtdcUserIDType;
    AskPrice: TThostFtdcPriceType;
    BidPrice: TThostFtdcPriceType;
    AskVolume: TThostFtdcVolumeType;
    BidVolume: TThostFtdcVolumeType;
    RequestID: TThostFtdcRequestIDType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    AskOffsetFlag: TThostFtdcOffsetFlagType;
    BidOffsetFlag: TThostFtdcOffsetFlagType;
    AskHedgeFlag: TThostFtdcHedgeFlagType;
    BidHedgeFlag: TThostFtdcHedgeFlagType;
    AskOrderRef: TThostFtdcOrderRefType;
    BidOrderRef: TThostFtdcOrderRefType;
    ForQuoteSysID: TThostFtdcOrderSysIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    ClientID: TThostFtdcClientIDType;
    reserve2: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    InstrumentID: TThostFtdcInstrumentIDType;
    IPAddress: TThostFtdcIPAddressType;
    ReplaceSysID: TThostFtdcOrderSysIDType;
    TimeCondition: TThostFtdcTimeConditionType;
    OrderMemo: TThostFtdcOrderMemoType;
    SessionReqSeq: TThostFtdcSequenceNo12Type;
  end;
  {$IF SizeOf(TThostFtdcInputQuoteField) <> 416}{$MESSAGE Error 'struct TThostFtdcInputQuoteField size mismatch: expect 416'}{$IFEND}

  PThostFtdcInputQuoteActionField = ^TThostFtdcInputQuoteActionField;
  TThostFtdcInputQuoteActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    QuoteActionRef: TThostFtdcOrderActionRefType;
    QuoteRef: TThostFtdcOrderRefType;
    RequestID: TThostFtdcRequestIDType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    QuoteSysID: TThostFtdcOrderSysIDType;
    ActionFlag: TThostFtdcActionFlagType;
    UserID: TThostFtdcUserIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    ClientID: TThostFtdcClientIDType;
    reserve2: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    InstrumentID: TThostFtdcInstrumentIDType;
    IPAddress: TThostFtdcIPAddressType;
    OrderMemo: TThostFtdcOrderMemoType;
    SessionReqSeq: TThostFtdcSequenceNo12Type;
  end;
  {$IF SizeOf(TThostFtdcInputQuoteActionField) <> 332}{$MESSAGE Error 'struct TThostFtdcInputQuoteActionField size mismatch: expect 332'}{$IFEND}

  PThostFtdcQuoteField = ^TThostFtdcQuoteField;
  TThostFtdcQuoteField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    QuoteRef: TThostFtdcOrderRefType;
    UserID: TThostFtdcUserIDType;
    AskPrice: TThostFtdcPriceType;
    BidPrice: TThostFtdcPriceType;
    AskVolume: TThostFtdcVolumeType;
    BidVolume: TThostFtdcVolumeType;
    RequestID: TThostFtdcRequestIDType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    AskOffsetFlag: TThostFtdcOffsetFlagType;
    BidOffsetFlag: TThostFtdcOffsetFlagType;
    AskHedgeFlag: TThostFtdcHedgeFlagType;
    BidHedgeFlag: TThostFtdcHedgeFlagType;
    QuoteLocalID: TThostFtdcOrderLocalIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    reserve2: TThostFtdcOldExchangeInstIDType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    NotifySequence: TThostFtdcSequenceNoType;
    OrderSubmitStatus: TThostFtdcOrderSubmitStatusType;
    TradingDay: TThostFtdcDateType;
    SettlementID: TThostFtdcSettlementIDType;
    QuoteSysID: TThostFtdcOrderSysIDType;
    InsertDate: TThostFtdcDateType;
    InsertTime: TThostFtdcTimeType;
    CancelTime: TThostFtdcTimeType;
    QuoteStatus: TThostFtdcOrderStatusType;
    ClearingPartID: TThostFtdcParticipantIDType;
    SequenceNo: TThostFtdcSequenceNoType;
    AskOrderSysID: TThostFtdcOrderSysIDType;
    BidOrderSysID: TThostFtdcOrderSysIDType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    UserProductInfo: TThostFtdcProductInfoType;
    StatusMsg: TThostFtdcErrorMsgType;
    ActiveUserID: TThostFtdcUserIDType;
    BrokerQuoteSeq: TThostFtdcSequenceNoType;
    AskOrderRef: TThostFtdcOrderRefType;
    BidOrderRef: TThostFtdcOrderRefType;
    ForQuoteSysID: TThostFtdcOrderSysIDType;
    BranchID: TThostFtdcBranchIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    AccountID: TThostFtdcAccountIDType;
    CurrencyID: TThostFtdcCurrencyIDType;
    reserve3: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    InstrumentID: TThostFtdcInstrumentIDType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
    IPAddress: TThostFtdcIPAddressType;
    ReplaceSysID: TThostFtdcOrderSysIDType;
    TimeCondition: TThostFtdcTimeConditionType;
    OrderMemo: TThostFtdcOrderMemoType;
    SessionReqSeq: TThostFtdcSequenceNo12Type;
  end;
  {$IF SizeOf(TThostFtdcQuoteField) <> 856}{$MESSAGE Error 'struct TThostFtdcQuoteField size mismatch: expect 856'}{$IFEND}

  PThostFtdcQuoteActionField = ^TThostFtdcQuoteActionField;
  TThostFtdcQuoteActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    QuoteActionRef: TThostFtdcOrderActionRefType;
    QuoteRef: TThostFtdcOrderRefType;
    RequestID: TThostFtdcRequestIDType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    QuoteSysID: TThostFtdcOrderSysIDType;
    ActionFlag: TThostFtdcActionFlagType;
    ActionDate: TThostFtdcDateType;
    ActionTime: TThostFtdcTimeType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    QuoteLocalID: TThostFtdcOrderLocalIDType;
    ActionLocalID: TThostFtdcOrderLocalIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    OrderActionStatus: TThostFtdcOrderActionStatusType;
    UserID: TThostFtdcUserIDType;
    StatusMsg: TThostFtdcErrorMsgType;
    reserve1: TThostFtdcOldInstrumentIDType;
    BranchID: TThostFtdcBranchIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    reserve2: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    InstrumentID: TThostFtdcInstrumentIDType;
    IPAddress: TThostFtdcIPAddressType;
    OrderMemo: TThostFtdcOrderMemoType;
    SessionReqSeq: TThostFtdcSequenceNo12Type;
  end;
  {$IF SizeOf(TThostFtdcQuoteActionField) <> 524}{$MESSAGE Error 'struct TThostFtdcQuoteActionField size mismatch: expect 524'}{$IFEND}

  PThostFtdcQryQuoteField = ^TThostFtdcQryQuoteField;
  TThostFtdcQryQuoteField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    QuoteSysID: TThostFtdcOrderSysIDType;
    InsertTimeStart: TThostFtdcTimeType;
    InsertTimeEnd: TThostFtdcTimeType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryQuoteField) <> 201}{$MESSAGE Error 'struct TThostFtdcQryQuoteField size mismatch: expect 201'}{$IFEND}

  PThostFtdcExchangeQuoteField = ^TThostFtdcExchangeQuoteField;
  TThostFtdcExchangeQuoteField = record
    AskPrice: TThostFtdcPriceType;
    BidPrice: TThostFtdcPriceType;
    AskVolume: TThostFtdcVolumeType;
    BidVolume: TThostFtdcVolumeType;
    RequestID: TThostFtdcRequestIDType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    AskOffsetFlag: TThostFtdcOffsetFlagType;
    BidOffsetFlag: TThostFtdcOffsetFlagType;
    AskHedgeFlag: TThostFtdcHedgeFlagType;
    BidHedgeFlag: TThostFtdcHedgeFlagType;
    QuoteLocalID: TThostFtdcOrderLocalIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    reserve1: TThostFtdcOldExchangeInstIDType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    NotifySequence: TThostFtdcSequenceNoType;
    OrderSubmitStatus: TThostFtdcOrderSubmitStatusType;
    TradingDay: TThostFtdcDateType;
    SettlementID: TThostFtdcSettlementIDType;
    QuoteSysID: TThostFtdcOrderSysIDType;
    InsertDate: TThostFtdcDateType;
    InsertTime: TThostFtdcTimeType;
    CancelTime: TThostFtdcTimeType;
    QuoteStatus: TThostFtdcOrderStatusType;
    ClearingPartID: TThostFtdcParticipantIDType;
    SequenceNo: TThostFtdcSequenceNoType;
    AskOrderSysID: TThostFtdcOrderSysIDType;
    BidOrderSysID: TThostFtdcOrderSysIDType;
    ForQuoteSysID: TThostFtdcOrderSysIDType;
    BranchID: TThostFtdcBranchIDType;
    reserve2: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
    IPAddress: TThostFtdcIPAddressType;
    TimeCondition: TThostFtdcTimeConditionType;
  end;
  {$IF SizeOf(TThostFtdcExchangeQuoteField) <> 464}{$MESSAGE Error 'struct TThostFtdcExchangeQuoteField size mismatch: expect 464'}{$IFEND}

  PThostFtdcQryExchangeQuoteField = ^TThostFtdcQryExchangeQuoteField;
  TThostFtdcQryExchangeQuoteField = record
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    reserve1: TThostFtdcOldExchangeInstIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    TraderID: TThostFtdcTraderIDType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
  end;
  {$IF SizeOf(TThostFtdcQryExchangeQuoteField) <> 164}{$MESSAGE Error 'struct TThostFtdcQryExchangeQuoteField size mismatch: expect 164'}{$IFEND}

  PThostFtdcQryQuoteActionField = ^TThostFtdcQryQuoteActionField;
  TThostFtdcQryQuoteActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ExchangeID: TThostFtdcExchangeIDType;
  end;
  {$IF SizeOf(TThostFtdcQryQuoteActionField) <> 33}{$MESSAGE Error 'struct TThostFtdcQryQuoteActionField size mismatch: expect 33'}{$IFEND}

  PThostFtdcExchangeQuoteActionField = ^TThostFtdcExchangeQuoteActionField;
  TThostFtdcExchangeQuoteActionField = record
    ExchangeID: TThostFtdcExchangeIDType;
    QuoteSysID: TThostFtdcOrderSysIDType;
    ActionFlag: TThostFtdcActionFlagType;
    ActionDate: TThostFtdcDateType;
    ActionTime: TThostFtdcTimeType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    QuoteLocalID: TThostFtdcOrderLocalIDType;
    ActionLocalID: TThostFtdcOrderLocalIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    OrderActionStatus: TThostFtdcOrderActionStatusType;
    UserID: TThostFtdcUserIDType;
    reserve1: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcExchangeQuoteActionField) <> 232}{$MESSAGE Error 'struct TThostFtdcExchangeQuoteActionField size mismatch: expect 232'}{$IFEND}

  PThostFtdcQryExchangeQuoteActionField = ^TThostFtdcQryExchangeQuoteActionField;
  TThostFtdcQryExchangeQuoteActionField = record
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    TraderID: TThostFtdcTraderIDType;
  end;
  {$IF SizeOf(TThostFtdcQryExchangeQuoteActionField) <> 52}{$MESSAGE Error 'struct TThostFtdcQryExchangeQuoteActionField size mismatch: expect 52'}{$IFEND}

  PThostFtdcOptionInstrDeltaField = ^TThostFtdcOptionInstrDeltaField;
  TThostFtdcOptionInstrDeltaField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    InvestorRange: TThostFtdcInvestorRangeType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    Delta: TThostFtdcRatioType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcOptionInstrDeltaField) <> 152}{$MESSAGE Error 'struct TThostFtdcOptionInstrDeltaField size mismatch: expect 152'}{$IFEND}

  PThostFtdcForQuoteRspField = ^TThostFtdcForQuoteRspField;
  TThostFtdcForQuoteRspField = record
    TradingDay: TThostFtdcDateType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ForQuoteSysID: TThostFtdcOrderSysIDType;
    ForQuoteTime: TThostFtdcTimeType;
    ActionDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcForQuoteRspField) <> 169}{$MESSAGE Error 'struct TThostFtdcForQuoteRspField size mismatch: expect 169'}{$IFEND}

  PThostFtdcStrikeOffsetField = ^TThostFtdcStrikeOffsetField;
  TThostFtdcStrikeOffsetField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    InvestorRange: TThostFtdcInvestorRangeType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    Offset: TThostFtdcMoneyType;
    OffsetType: TThostFtdcStrikeOffsetTypeType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcStrikeOffsetField) <> 152}{$MESSAGE Error 'struct TThostFtdcStrikeOffsetField size mismatch: expect 152'}{$IFEND}

  PThostFtdcQryStrikeOffsetField = ^TThostFtdcQryStrikeOffsetField;
  TThostFtdcQryStrikeOffsetField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryStrikeOffsetField) <> 136}{$MESSAGE Error 'struct TThostFtdcQryStrikeOffsetField size mismatch: expect 136'}{$IFEND}

  PThostFtdcInputBatchOrderActionField = ^TThostFtdcInputBatchOrderActionField;
  TThostFtdcInputBatchOrderActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    OrderActionRef: TThostFtdcOrderActionRefType;
    RequestID: TThostFtdcRequestIDType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    UserID: TThostFtdcUserIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    reserve1: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcInputBatchOrderActionField) <> 152}{$MESSAGE Error 'struct TThostFtdcInputBatchOrderActionField size mismatch: expect 152'}{$IFEND}

  PThostFtdcBatchOrderActionField = ^TThostFtdcBatchOrderActionField;
  TThostFtdcBatchOrderActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    OrderActionRef: TThostFtdcOrderActionRefType;
    RequestID: TThostFtdcRequestIDType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ActionDate: TThostFtdcDateType;
    ActionTime: TThostFtdcTimeType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    ActionLocalID: TThostFtdcOrderLocalIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    OrderActionStatus: TThostFtdcOrderActionStatusType;
    UserID: TThostFtdcUserIDType;
    StatusMsg: TThostFtdcErrorMsgType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    reserve1: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcBatchOrderActionField) <> 336}{$MESSAGE Error 'struct TThostFtdcBatchOrderActionField size mismatch: expect 336'}{$IFEND}

  PThostFtdcExchangeBatchOrderActionField = ^TThostFtdcExchangeBatchOrderActionField;
  TThostFtdcExchangeBatchOrderActionField = record
    ExchangeID: TThostFtdcExchangeIDType;
    ActionDate: TThostFtdcDateType;
    ActionTime: TThostFtdcTimeType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    ActionLocalID: TThostFtdcOrderLocalIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    OrderActionStatus: TThostFtdcOrderActionStatusType;
    UserID: TThostFtdcUserIDType;
    reserve1: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcExchangeBatchOrderActionField) <> 196}{$MESSAGE Error 'struct TThostFtdcExchangeBatchOrderActionField size mismatch: expect 196'}{$IFEND}

  PThostFtdcQryBatchOrderActionField = ^TThostFtdcQryBatchOrderActionField;
  TThostFtdcQryBatchOrderActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ExchangeID: TThostFtdcExchangeIDType;
  end;
  {$IF SizeOf(TThostFtdcQryBatchOrderActionField) <> 33}{$MESSAGE Error 'struct TThostFtdcQryBatchOrderActionField size mismatch: expect 33'}{$IFEND}

  PThostFtdcCombInstrumentGuardField = ^TThostFtdcCombInstrumentGuardField;
  TThostFtdcCombInstrumentGuardField = record
    BrokerID: TThostFtdcBrokerIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    GuarantRatio: TThostFtdcRatioType;
    ExchangeID: TThostFtdcExchangeIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcCombInstrumentGuardField) <> 152}{$MESSAGE Error 'struct TThostFtdcCombInstrumentGuardField size mismatch: expect 152'}{$IFEND}

  PThostFtdcQryCombInstrumentGuardField = ^TThostFtdcQryCombInstrumentGuardField;
  TThostFtdcQryCombInstrumentGuardField = record
    BrokerID: TThostFtdcBrokerIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryCombInstrumentGuardField) <> 132}{$MESSAGE Error 'struct TThostFtdcQryCombInstrumentGuardField size mismatch: expect 132'}{$IFEND}

  PThostFtdcInputCombActionField = ^TThostFtdcInputCombActionField;
  TThostFtdcInputCombActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    CombActionRef: TThostFtdcOrderRefType;
    UserID: TThostFtdcUserIDType;
    Direction: TThostFtdcDirectionType;
    Volume: TThostFtdcVolumeType;
    CombDirection: TThostFtdcCombDirectionType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    ExchangeID: TThostFtdcExchangeIDType;
    reserve2: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcInputCombActionField) <> 284}{$MESSAGE Error 'struct TThostFtdcInputCombActionField size mismatch: expect 284'}{$IFEND}

  PThostFtdcCombActionField = ^TThostFtdcCombActionField;
  TThostFtdcCombActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    CombActionRef: TThostFtdcOrderRefType;
    UserID: TThostFtdcUserIDType;
    Direction: TThostFtdcDirectionType;
    Volume: TThostFtdcVolumeType;
    CombDirection: TThostFtdcCombDirectionType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    ActionLocalID: TThostFtdcOrderLocalIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    reserve2: TThostFtdcOldExchangeInstIDType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    ActionStatus: TThostFtdcOrderActionStatusType;
    NotifySequence: TThostFtdcSequenceNoType;
    TradingDay: TThostFtdcDateType;
    SettlementID: TThostFtdcSettlementIDType;
    SequenceNo: TThostFtdcSequenceNoType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    UserProductInfo: TThostFtdcProductInfoType;
    StatusMsg: TThostFtdcErrorMsgType;
    reserve3: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    ComTradeID: TThostFtdcTradeIDType;
    BranchID: TThostFtdcBranchIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcCombActionField) <> 604}{$MESSAGE Error 'struct TThostFtdcCombActionField size mismatch: expect 604'}{$IFEND}

  PThostFtdcQryCombActionField = ^TThostFtdcQryCombActionField;
  TThostFtdcQryCombActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryCombActionField) <> 162}{$MESSAGE Error 'struct TThostFtdcQryCombActionField size mismatch: expect 162'}{$IFEND}

  PThostFtdcExchangeCombActionField = ^TThostFtdcExchangeCombActionField;
  TThostFtdcExchangeCombActionField = record
    Direction: TThostFtdcDirectionType;
    Volume: TThostFtdcVolumeType;
    CombDirection: TThostFtdcCombDirectionType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    ActionLocalID: TThostFtdcOrderLocalIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    reserve1: TThostFtdcOldExchangeInstIDType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    ActionStatus: TThostFtdcOrderActionStatusType;
    NotifySequence: TThostFtdcSequenceNoType;
    TradingDay: TThostFtdcDateType;
    SettlementID: TThostFtdcSettlementIDType;
    SequenceNo: TThostFtdcSequenceNoType;
    reserve2: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    ComTradeID: TThostFtdcTradeIDType;
    BranchID: TThostFtdcBranchIDType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcExchangeCombActionField) <> 324}{$MESSAGE Error 'struct TThostFtdcExchangeCombActionField size mismatch: expect 324'}{$IFEND}

  PThostFtdcQryExchangeCombActionField = ^TThostFtdcQryExchangeCombActionField;
  TThostFtdcQryExchangeCombActionField = record
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    reserve1: TThostFtdcOldExchangeInstIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    TraderID: TThostFtdcTraderIDType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
  end;
  {$IF SizeOf(TThostFtdcQryExchangeCombActionField) <> 164}{$MESSAGE Error 'struct TThostFtdcQryExchangeCombActionField size mismatch: expect 164'}{$IFEND}

  PThostFtdcProductExchRateField = ^TThostFtdcProductExchRateField;
  TThostFtdcProductExchRateField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    QuoteCurrencyID: TThostFtdcCurrencyIDType;
    ExchangeRate: TThostFtdcExchangeRateType;
    ExchangeID: TThostFtdcExchangeIDType;
    ProductID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcProductExchRateField) <> 144}{$MESSAGE Error 'struct TThostFtdcProductExchRateField size mismatch: expect 144'}{$IFEND}

  PThostFtdcQryProductExchRateField = ^TThostFtdcQryProductExchRateField;
  TThostFtdcQryProductExchRateField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ProductID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryProductExchRateField) <> 121}{$MESSAGE Error 'struct TThostFtdcQryProductExchRateField size mismatch: expect 121'}{$IFEND}

  PThostFtdcQryForQuoteParamField = ^TThostFtdcQryForQuoteParamField;
  TThostFtdcQryForQuoteParamField = record
    BrokerID: TThostFtdcBrokerIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryForQuoteParamField) <> 132}{$MESSAGE Error 'struct TThostFtdcQryForQuoteParamField size mismatch: expect 132'}{$IFEND}

  PThostFtdcForQuoteParamField = ^TThostFtdcForQuoteParamField;
  TThostFtdcForQuoteParamField = record
    BrokerID: TThostFtdcBrokerIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    LastPrice: TThostFtdcPriceType;
    PriceInterval: TThostFtdcPriceType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcForQuoteParamField) <> 160}{$MESSAGE Error 'struct TThostFtdcForQuoteParamField size mismatch: expect 160'}{$IFEND}

  PThostFtdcMMOptionInstrCommRateField = ^TThostFtdcMMOptionInstrCommRateField;
  TThostFtdcMMOptionInstrCommRateField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    InvestorRange: TThostFtdcInvestorRangeType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    OpenRatioByMoney: TThostFtdcRatioType;
    OpenRatioByVolume: TThostFtdcRatioType;
    CloseRatioByMoney: TThostFtdcRatioType;
    CloseRatioByVolume: TThostFtdcRatioType;
    CloseTodayRatioByMoney: TThostFtdcRatioType;
    CloseTodayRatioByVolume: TThostFtdcRatioType;
    StrikeRatioByMoney: TThostFtdcRatioType;
    StrikeRatioByVolume: TThostFtdcRatioType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcMMOptionInstrCommRateField) <> 208}{$MESSAGE Error 'struct TThostFtdcMMOptionInstrCommRateField size mismatch: expect 208'}{$IFEND}

  PThostFtdcQryMMOptionInstrCommRateField = ^TThostFtdcQryMMOptionInstrCommRateField;
  TThostFtdcQryMMOptionInstrCommRateField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryMMOptionInstrCommRateField) <> 136}{$MESSAGE Error 'struct TThostFtdcQryMMOptionInstrCommRateField size mismatch: expect 136'}{$IFEND}

  PThostFtdcMMInstrumentCommissionRateField = ^TThostFtdcMMInstrumentCommissionRateField;
  TThostFtdcMMInstrumentCommissionRateField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    InvestorRange: TThostFtdcInvestorRangeType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    OpenRatioByMoney: TThostFtdcRatioType;
    OpenRatioByVolume: TThostFtdcRatioType;
    CloseRatioByMoney: TThostFtdcRatioType;
    CloseRatioByVolume: TThostFtdcRatioType;
    CloseTodayRatioByMoney: TThostFtdcRatioType;
    CloseTodayRatioByVolume: TThostFtdcRatioType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcMMInstrumentCommissionRateField) <> 192}{$MESSAGE Error 'struct TThostFtdcMMInstrumentCommissionRateField size mismatch: expect 192'}{$IFEND}

  PThostFtdcQryMMInstrumentCommissionRateField = ^TThostFtdcQryMMInstrumentCommissionRateField;
  TThostFtdcQryMMInstrumentCommissionRateField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryMMInstrumentCommissionRateField) <> 136}{$MESSAGE Error 'struct TThostFtdcQryMMInstrumentCommissionRateField size mismatch: expect 136'}{$IFEND}

  PThostFtdcInstrumentOrderCommRateField = ^TThostFtdcInstrumentOrderCommRateField;
  TThostFtdcInstrumentOrderCommRateField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    InvestorRange: TThostFtdcInvestorRangeType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    OrderCommByVolume: TThostFtdcRatioType;
    OrderActionCommByVolume: TThostFtdcRatioType;
    ExchangeID: TThostFtdcExchangeIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    OrderCommByTrade: TThostFtdcRatioType;
    OrderActionCommByTrade: TThostFtdcRatioType;
  end;
  {$IF SizeOf(TThostFtdcInstrumentOrderCommRateField) <> 208}{$MESSAGE Error 'struct TThostFtdcInstrumentOrderCommRateField size mismatch: expect 208'}{$IFEND}

  PThostFtdcQryInstrumentOrderCommRateField = ^TThostFtdcQryInstrumentOrderCommRateField;
  TThostFtdcQryInstrumentOrderCommRateField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryInstrumentOrderCommRateField) <> 136}{$MESSAGE Error 'struct TThostFtdcQryInstrumentOrderCommRateField size mismatch: expect 136'}{$IFEND}

  PThostFtdcTradeParamField = ^TThostFtdcTradeParamField;
  TThostFtdcTradeParamField = record
    BrokerID: TThostFtdcBrokerIDType;
    TradeParamID: TThostFtdcTradeParamIDType;
    TradeParamValue: TThostFtdcSettlementParamValueType;
    Memo: TThostFtdcMemoType;
  end;
  {$IF SizeOf(TThostFtdcTradeParamField) <> 429}{$MESSAGE Error 'struct TThostFtdcTradeParamField size mismatch: expect 429'}{$IFEND}

  PThostFtdcInstrumentMarginRateULField = ^TThostFtdcInstrumentMarginRateULField;
  TThostFtdcInstrumentMarginRateULField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    InvestorRange: TThostFtdcInvestorRangeType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    LongMarginRatioByMoney: TThostFtdcRatioType;
    LongMarginRatioByVolume: TThostFtdcMoneyType;
    ShortMarginRatioByMoney: TThostFtdcRatioType;
    ShortMarginRatioByVolume: TThostFtdcMoneyType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcInstrumentMarginRateULField) <> 184}{$MESSAGE Error 'struct TThostFtdcInstrumentMarginRateULField size mismatch: expect 184'}{$IFEND}

  PThostFtdcFutureLimitPosiParamField = ^TThostFtdcFutureLimitPosiParamField;
  TThostFtdcFutureLimitPosiParamField = record
    InvestorRange: TThostFtdcInvestorRangeType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    SpecOpenVolume: TThostFtdcVolumeType;
    ArbiOpenVolume: TThostFtdcVolumeType;
    OpenVolume: TThostFtdcVolumeType;
    ProductID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcFutureLimitPosiParamField) <> 152}{$MESSAGE Error 'struct TThostFtdcFutureLimitPosiParamField size mismatch: expect 152'}{$IFEND}

  PThostFtdcLoginForbiddenIPField = ^TThostFtdcLoginForbiddenIPField;
  TThostFtdcLoginForbiddenIPField = record
    reserve1: TThostFtdcOldIPAddressType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcLoginForbiddenIPField) <> 49}{$MESSAGE Error 'struct TThostFtdcLoginForbiddenIPField size mismatch: expect 49'}{$IFEND}

  PThostFtdcIPListField = ^TThostFtdcIPListField;
  TThostFtdcIPListField = record
    reserve1: TThostFtdcOldIPAddressType;
    IsWhite: TThostFtdcBoolType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcIPListField) <> 56}{$MESSAGE Error 'struct TThostFtdcIPListField size mismatch: expect 56'}{$IFEND}

  PThostFtdcInputOptionSelfCloseField = ^TThostFtdcInputOptionSelfCloseField;
  TThostFtdcInputOptionSelfCloseField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    OptionSelfCloseRef: TThostFtdcOrderRefType;
    UserID: TThostFtdcUserIDType;
    Volume: TThostFtdcVolumeType;
    RequestID: TThostFtdcRequestIDType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    OptSelfCloseFlag: TThostFtdcOptSelfCloseFlagType;
    ExchangeID: TThostFtdcExchangeIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    AccountID: TThostFtdcAccountIDType;
    CurrencyID: TThostFtdcCurrencyIDType;
    ClientID: TThostFtdcClientIDType;
    reserve2: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    InstrumentID: TThostFtdcInstrumentIDType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcInputOptionSelfCloseField) <> 320}{$MESSAGE Error 'struct TThostFtdcInputOptionSelfCloseField size mismatch: expect 320'}{$IFEND}

  PThostFtdcInputOptionSelfCloseActionField = ^TThostFtdcInputOptionSelfCloseActionField;
  TThostFtdcInputOptionSelfCloseActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    OptionSelfCloseActionRef: TThostFtdcOrderActionRefType;
    OptionSelfCloseRef: TThostFtdcOrderRefType;
    RequestID: TThostFtdcRequestIDType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    OptionSelfCloseSysID: TThostFtdcOrderSysIDType;
    ActionFlag: TThostFtdcActionFlagType;
    UserID: TThostFtdcUserIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    reserve2: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    InstrumentID: TThostFtdcInstrumentIDType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcInputOptionSelfCloseActionField) <> 304}{$MESSAGE Error 'struct TThostFtdcInputOptionSelfCloseActionField size mismatch: expect 304'}{$IFEND}

  PThostFtdcOptionSelfCloseField = ^TThostFtdcOptionSelfCloseField;
  TThostFtdcOptionSelfCloseField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    OptionSelfCloseRef: TThostFtdcOrderRefType;
    UserID: TThostFtdcUserIDType;
    Volume: TThostFtdcVolumeType;
    RequestID: TThostFtdcRequestIDType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    OptSelfCloseFlag: TThostFtdcOptSelfCloseFlagType;
    OptionSelfCloseLocalID: TThostFtdcOrderLocalIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    reserve2: TThostFtdcOldExchangeInstIDType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    OrderSubmitStatus: TThostFtdcOrderSubmitStatusType;
    NotifySequence: TThostFtdcSequenceNoType;
    TradingDay: TThostFtdcDateType;
    SettlementID: TThostFtdcSettlementIDType;
    OptionSelfCloseSysID: TThostFtdcOrderSysIDType;
    InsertDate: TThostFtdcDateType;
    InsertTime: TThostFtdcTimeType;
    CancelTime: TThostFtdcTimeType;
    ExecResult: TThostFtdcExecResultType;
    ClearingPartID: TThostFtdcParticipantIDType;
    SequenceNo: TThostFtdcSequenceNoType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    UserProductInfo: TThostFtdcProductInfoType;
    StatusMsg: TThostFtdcErrorMsgType;
    ActiveUserID: TThostFtdcUserIDType;
    BrokerOptionSelfCloseSeq: TThostFtdcSequenceNoType;
    BranchID: TThostFtdcBranchIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    AccountID: TThostFtdcAccountIDType;
    CurrencyID: TThostFtdcCurrencyIDType;
    reserve3: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    InstrumentID: TThostFtdcInstrumentIDType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcOptionSelfCloseField) <> 700}{$MESSAGE Error 'struct TThostFtdcOptionSelfCloseField size mismatch: expect 700'}{$IFEND}

  PThostFtdcOptionSelfCloseActionField = ^TThostFtdcOptionSelfCloseActionField;
  TThostFtdcOptionSelfCloseActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    OptionSelfCloseActionRef: TThostFtdcOrderActionRefType;
    OptionSelfCloseRef: TThostFtdcOrderRefType;
    RequestID: TThostFtdcRequestIDType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    OptionSelfCloseSysID: TThostFtdcOrderSysIDType;
    ActionFlag: TThostFtdcActionFlagType;
    ActionDate: TThostFtdcDateType;
    ActionTime: TThostFtdcTimeType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    OptionSelfCloseLocalID: TThostFtdcOrderLocalIDType;
    ActionLocalID: TThostFtdcOrderLocalIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    OrderActionStatus: TThostFtdcOrderActionStatusType;
    UserID: TThostFtdcUserIDType;
    StatusMsg: TThostFtdcErrorMsgType;
    reserve1: TThostFtdcOldInstrumentIDType;
    BranchID: TThostFtdcBranchIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    reserve2: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    InstrumentID: TThostFtdcInstrumentIDType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcOptionSelfCloseActionField) <> 508}{$MESSAGE Error 'struct TThostFtdcOptionSelfCloseActionField size mismatch: expect 508'}{$IFEND}

  PThostFtdcQryOptionSelfCloseField = ^TThostFtdcQryOptionSelfCloseField;
  TThostFtdcQryOptionSelfCloseField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    OptionSelfCloseSysID: TThostFtdcOrderSysIDType;
    InsertTimeStart: TThostFtdcTimeType;
    InsertTimeEnd: TThostFtdcTimeType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryOptionSelfCloseField) <> 184}{$MESSAGE Error 'struct TThostFtdcQryOptionSelfCloseField size mismatch: expect 184'}{$IFEND}

  PThostFtdcExchangeOptionSelfCloseField = ^TThostFtdcExchangeOptionSelfCloseField;
  TThostFtdcExchangeOptionSelfCloseField = record
    Volume: TThostFtdcVolumeType;
    RequestID: TThostFtdcRequestIDType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    OptSelfCloseFlag: TThostFtdcOptSelfCloseFlagType;
    OptionSelfCloseLocalID: TThostFtdcOrderLocalIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    reserve1: TThostFtdcOldExchangeInstIDType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    OrderSubmitStatus: TThostFtdcOrderSubmitStatusType;
    NotifySequence: TThostFtdcSequenceNoType;
    TradingDay: TThostFtdcDateType;
    SettlementID: TThostFtdcSettlementIDType;
    OptionSelfCloseSysID: TThostFtdcOrderSysIDType;
    InsertDate: TThostFtdcDateType;
    InsertTime: TThostFtdcTimeType;
    CancelTime: TThostFtdcTimeType;
    ExecResult: TThostFtdcExecResultType;
    ClearingPartID: TThostFtdcParticipantIDType;
    SequenceNo: TThostFtdcSequenceNoType;
    BranchID: TThostFtdcBranchIDType;
    reserve2: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcExchangeOptionSelfCloseField) <> 380}{$MESSAGE Error 'struct TThostFtdcExchangeOptionSelfCloseField size mismatch: expect 380'}{$IFEND}

  PThostFtdcQryOptionSelfCloseActionField = ^TThostFtdcQryOptionSelfCloseActionField;
  TThostFtdcQryOptionSelfCloseActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ExchangeID: TThostFtdcExchangeIDType;
  end;
  {$IF SizeOf(TThostFtdcQryOptionSelfCloseActionField) <> 33}{$MESSAGE Error 'struct TThostFtdcQryOptionSelfCloseActionField size mismatch: expect 33'}{$IFEND}

  PThostFtdcExchangeOptionSelfCloseActionField = ^TThostFtdcExchangeOptionSelfCloseActionField;
  TThostFtdcExchangeOptionSelfCloseActionField = record
    ExchangeID: TThostFtdcExchangeIDType;
    OptionSelfCloseSysID: TThostFtdcOrderSysIDType;
    ActionFlag: TThostFtdcActionFlagType;
    ActionDate: TThostFtdcDateType;
    ActionTime: TThostFtdcTimeType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    OptionSelfCloseLocalID: TThostFtdcOrderLocalIDType;
    ActionLocalID: TThostFtdcOrderLocalIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    OrderActionStatus: TThostFtdcOrderActionStatusType;
    UserID: TThostFtdcUserIDType;
    BranchID: TThostFtdcBranchIDType;
    reserve1: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    reserve2: TThostFtdcOldExchangeInstIDType;
    OptSelfCloseFlag: TThostFtdcOptSelfCloseFlagType;
    IPAddress: TThostFtdcIPAddressType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
  end;
  {$IF SizeOf(TThostFtdcExchangeOptionSelfCloseActionField) <> 356}{$MESSAGE Error 'struct TThostFtdcExchangeOptionSelfCloseActionField size mismatch: expect 356'}{$IFEND}

  PThostFtdcSyncDelaySwapField = ^TThostFtdcSyncDelaySwapField;
  TThostFtdcSyncDelaySwapField = record
    DelaySwapSeqNo: TThostFtdcDepositSeqNoType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    FromCurrencyID: TThostFtdcCurrencyIDType;
    FromAmount: TThostFtdcMoneyType;
    FromFrozenSwap: TThostFtdcMoneyType;
    FromRemainSwap: TThostFtdcMoneyType;
    ToCurrencyID: TThostFtdcCurrencyIDType;
    ToAmount: TThostFtdcMoneyType;
    IsManualSwap: TThostFtdcBoolType;
    IsAllRemainSetZero: TThostFtdcBoolType;
  end;
  {$IF SizeOf(TThostFtdcSyncDelaySwapField) <> 96}{$MESSAGE Error 'struct TThostFtdcSyncDelaySwapField size mismatch: expect 96'}{$IFEND}

  PThostFtdcQrySyncDelaySwapField = ^TThostFtdcQrySyncDelaySwapField;
  TThostFtdcQrySyncDelaySwapField = record
    BrokerID: TThostFtdcBrokerIDType;
    DelaySwapSeqNo: TThostFtdcDepositSeqNoType;
  end;
  {$IF SizeOf(TThostFtdcQrySyncDelaySwapField) <> 26}{$MESSAGE Error 'struct TThostFtdcQrySyncDelaySwapField size mismatch: expect 26'}{$IFEND}

  PThostFtdcInvestUnitField = ^TThostFtdcInvestUnitField;
  TThostFtdcInvestUnitField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    InvestorUnitName: TThostFtdcPartyNameType;
    InvestorGroupID: TThostFtdcInvestorIDType;
    CommModelID: TThostFtdcInvestorIDType;
    MarginModelID: TThostFtdcInvestorIDType;
    AccountID: TThostFtdcAccountIDType;
    CurrencyID: TThostFtdcCurrencyIDType;
  end;
  {$IF SizeOf(TThostFtdcInvestUnitField) <> 178}{$MESSAGE Error 'struct TThostFtdcInvestUnitField size mismatch: expect 178'}{$IFEND}

  PThostFtdcQryInvestUnitField = ^TThostFtdcQryInvestUnitField;
  TThostFtdcQryInvestUnitField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
  end;
  {$IF SizeOf(TThostFtdcQryInvestUnitField) <> 41}{$MESSAGE Error 'struct TThostFtdcQryInvestUnitField size mismatch: expect 41'}{$IFEND}

  PThostFtdcSecAgentCheckModeField = ^TThostFtdcSecAgentCheckModeField;
  TThostFtdcSecAgentCheckModeField = record
    InvestorID: TThostFtdcInvestorIDType;
    BrokerID: TThostFtdcBrokerIDType;
    CurrencyID: TThostFtdcCurrencyIDType;
    BrokerSecAgentID: TThostFtdcAccountIDType;
    CheckSelfAccount: TThostFtdcBoolType;
  end;
  {$IF SizeOf(TThostFtdcSecAgentCheckModeField) <> 48}{$MESSAGE Error 'struct TThostFtdcSecAgentCheckModeField size mismatch: expect 48'}{$IFEND}

  PThostFtdcSecAgentTradeInfoField = ^TThostFtdcSecAgentTradeInfoField;
  TThostFtdcSecAgentTradeInfoField = record
    BrokerID: TThostFtdcBrokerIDType;
    BrokerSecAgentID: TThostFtdcAccountIDType;
    InvestorID: TThostFtdcInvestorIDType;
    LongCustomerName: TThostFtdcLongIndividualNameType;
  end;
  {$IF SizeOf(TThostFtdcSecAgentTradeInfoField) <> 198}{$MESSAGE Error 'struct TThostFtdcSecAgentTradeInfoField size mismatch: expect 198'}{$IFEND}

  PThostFtdcMarketDataField = ^TThostFtdcMarketDataField;
  TThostFtdcMarketDataField = record
    TradingDay: TThostFtdcDateType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    reserve2: TThostFtdcOldExchangeInstIDType;
    LastPrice: TThostFtdcPriceType;
    PreSettlementPrice: TThostFtdcPriceType;
    PreClosePrice: TThostFtdcPriceType;
    PreOpenInterest: TThostFtdcLargeVolumeType;
    OpenPrice: TThostFtdcPriceType;
    HighestPrice: TThostFtdcPriceType;
    LowestPrice: TThostFtdcPriceType;
    Volume: TThostFtdcVolumeType;
    Turnover: TThostFtdcMoneyType;
    OpenInterest: TThostFtdcLargeVolumeType;
    ClosePrice: TThostFtdcPriceType;
    SettlementPrice: TThostFtdcPriceType;
    UpperLimitPrice: TThostFtdcPriceType;
    LowerLimitPrice: TThostFtdcPriceType;
    PreDelta: TThostFtdcRatioType;
    CurrDelta: TThostFtdcRatioType;
    UpdateTime: TThostFtdcTimeType;
    UpdateMillisec: TThostFtdcMillisecType;
    ActionDay: TThostFtdcDateType;
    InstrumentID: TThostFtdcInstrumentIDType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
  end;
  {$IF SizeOf(TThostFtdcMarketDataField) <> 400}{$MESSAGE Error 'struct TThostFtdcMarketDataField size mismatch: expect 400'}{$IFEND}

  PThostFtdcMarketDataBaseField = ^TThostFtdcMarketDataBaseField;
  TThostFtdcMarketDataBaseField = record
    TradingDay: TThostFtdcDateType;
    PreSettlementPrice: TThostFtdcPriceType;
    PreClosePrice: TThostFtdcPriceType;
    PreOpenInterest: TThostFtdcLargeVolumeType;
    PreDelta: TThostFtdcRatioType;
  end;
  {$IF SizeOf(TThostFtdcMarketDataBaseField) <> 48}{$MESSAGE Error 'struct TThostFtdcMarketDataBaseField size mismatch: expect 48'}{$IFEND}

  PThostFtdcMarketDataStaticField = ^TThostFtdcMarketDataStaticField;
  TThostFtdcMarketDataStaticField = record
    OpenPrice: TThostFtdcPriceType;
    HighestPrice: TThostFtdcPriceType;
    LowestPrice: TThostFtdcPriceType;
    ClosePrice: TThostFtdcPriceType;
    UpperLimitPrice: TThostFtdcPriceType;
    LowerLimitPrice: TThostFtdcPriceType;
    SettlementPrice: TThostFtdcPriceType;
    CurrDelta: TThostFtdcRatioType;
  end;
  {$IF SizeOf(TThostFtdcMarketDataStaticField) <> 64}{$MESSAGE Error 'struct TThostFtdcMarketDataStaticField size mismatch: expect 64'}{$IFEND}

  PThostFtdcMarketDataLastMatchField = ^TThostFtdcMarketDataLastMatchField;
  TThostFtdcMarketDataLastMatchField = record
    LastPrice: TThostFtdcPriceType;
    Volume: TThostFtdcVolumeType;
    Turnover: TThostFtdcMoneyType;
    OpenInterest: TThostFtdcLargeVolumeType;
  end;
  {$IF SizeOf(TThostFtdcMarketDataLastMatchField) <> 32}{$MESSAGE Error 'struct TThostFtdcMarketDataLastMatchField size mismatch: expect 32'}{$IFEND}

  PThostFtdcMarketDataBestPriceField = ^TThostFtdcMarketDataBestPriceField;
  TThostFtdcMarketDataBestPriceField = record
    BidPrice1: TThostFtdcPriceType;
    BidVolume1: TThostFtdcVolumeType;
    AskPrice1: TThostFtdcPriceType;
    AskVolume1: TThostFtdcVolumeType;
  end;
  {$IF SizeOf(TThostFtdcMarketDataBestPriceField) <> 32}{$MESSAGE Error 'struct TThostFtdcMarketDataBestPriceField size mismatch: expect 32'}{$IFEND}

  PThostFtdcMarketDataBid23Field = ^TThostFtdcMarketDataBid23Field;
  TThostFtdcMarketDataBid23Field = record
    BidPrice2: TThostFtdcPriceType;
    BidVolume2: TThostFtdcVolumeType;
    BidPrice3: TThostFtdcPriceType;
    BidVolume3: TThostFtdcVolumeType;
  end;
  {$IF SizeOf(TThostFtdcMarketDataBid23Field) <> 32}{$MESSAGE Error 'struct TThostFtdcMarketDataBid23Field size mismatch: expect 32'}{$IFEND}

  PThostFtdcMarketDataAsk23Field = ^TThostFtdcMarketDataAsk23Field;
  TThostFtdcMarketDataAsk23Field = record
    AskPrice2: TThostFtdcPriceType;
    AskVolume2: TThostFtdcVolumeType;
    AskPrice3: TThostFtdcPriceType;
    AskVolume3: TThostFtdcVolumeType;
  end;
  {$IF SizeOf(TThostFtdcMarketDataAsk23Field) <> 32}{$MESSAGE Error 'struct TThostFtdcMarketDataAsk23Field size mismatch: expect 32'}{$IFEND}

  PThostFtdcMarketDataBid45Field = ^TThostFtdcMarketDataBid45Field;
  TThostFtdcMarketDataBid45Field = record
    BidPrice4: TThostFtdcPriceType;
    BidVolume4: TThostFtdcVolumeType;
    BidPrice5: TThostFtdcPriceType;
    BidVolume5: TThostFtdcVolumeType;
  end;
  {$IF SizeOf(TThostFtdcMarketDataBid45Field) <> 32}{$MESSAGE Error 'struct TThostFtdcMarketDataBid45Field size mismatch: expect 32'}{$IFEND}

  PThostFtdcMarketDataAsk45Field = ^TThostFtdcMarketDataAsk45Field;
  TThostFtdcMarketDataAsk45Field = record
    AskPrice4: TThostFtdcPriceType;
    AskVolume4: TThostFtdcVolumeType;
    AskPrice5: TThostFtdcPriceType;
    AskVolume5: TThostFtdcVolumeType;
  end;
  {$IF SizeOf(TThostFtdcMarketDataAsk45Field) <> 32}{$MESSAGE Error 'struct TThostFtdcMarketDataAsk45Field size mismatch: expect 32'}{$IFEND}

  PThostFtdcMarketDataUpdateTimeField = ^TThostFtdcMarketDataUpdateTimeField;
  TThostFtdcMarketDataUpdateTimeField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    UpdateTime: TThostFtdcTimeType;
    UpdateMillisec: TThostFtdcMillisecType;
    ActionDay: TThostFtdcDateType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcMarketDataUpdateTimeField) <> 136}{$MESSAGE Error 'struct TThostFtdcMarketDataUpdateTimeField size mismatch: expect 136'}{$IFEND}

  PThostFtdcMarketDataBandingPriceField = ^TThostFtdcMarketDataBandingPriceField;
  TThostFtdcMarketDataBandingPriceField = record
    BandingUpperPrice: TThostFtdcPriceType;
    BandingLowerPrice: TThostFtdcPriceType;
  end;
  {$IF SizeOf(TThostFtdcMarketDataBandingPriceField) <> 16}{$MESSAGE Error 'struct TThostFtdcMarketDataBandingPriceField size mismatch: expect 16'}{$IFEND}

  PThostFtdcMarketDataExchangeField = ^TThostFtdcMarketDataExchangeField;
  TThostFtdcMarketDataExchangeField = record
    ExchangeID: TThostFtdcExchangeIDType;
  end;
  {$IF SizeOf(TThostFtdcMarketDataExchangeField) <> 9}{$MESSAGE Error 'struct TThostFtdcMarketDataExchangeField size mismatch: expect 9'}{$IFEND}

  PThostFtdcSpecificInstrumentField = ^TThostFtdcSpecificInstrumentField;
  TThostFtdcSpecificInstrumentField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcSpecificInstrumentField) <> 112}{$MESSAGE Error 'struct TThostFtdcSpecificInstrumentField size mismatch: expect 112'}{$IFEND}

  PThostFtdcInstrumentStatusField = ^TThostFtdcInstrumentStatusField;
  TThostFtdcInstrumentStatusField = record
    ExchangeID: TThostFtdcExchangeIDType;
    reserve1: TThostFtdcOldExchangeInstIDType;
    SettlementGroupID: TThostFtdcSettlementGroupIDType;
    reserve2: TThostFtdcOldInstrumentIDType;
    InstrumentStatus: TThostFtdcInstrumentStatusType;
    TradingSegmentSN: TThostFtdcTradingSegmentSNType;
    EnterTime: TThostFtdcTimeType;
    EnterReason: TThostFtdcInstStatusEnterReasonType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcInstrumentStatusField) <> 260}{$MESSAGE Error 'struct TThostFtdcInstrumentStatusField size mismatch: expect 260'}{$IFEND}

  PThostFtdcQryInstrumentStatusField = ^TThostFtdcQryInstrumentStatusField;
  TThostFtdcQryInstrumentStatusField = record
    ExchangeID: TThostFtdcExchangeIDType;
    reserve1: TThostFtdcOldExchangeInstIDType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
  end;
  {$IF SizeOf(TThostFtdcQryInstrumentStatusField) <> 121}{$MESSAGE Error 'struct TThostFtdcQryInstrumentStatusField size mismatch: expect 121'}{$IFEND}

  PThostFtdcInvestorAccountField = ^TThostFtdcInvestorAccountField;
  TThostFtdcInvestorAccountField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    AccountID: TThostFtdcAccountIDType;
    CurrencyID: TThostFtdcCurrencyIDType;
  end;
  {$IF SizeOf(TThostFtdcInvestorAccountField) <> 41}{$MESSAGE Error 'struct TThostFtdcInvestorAccountField size mismatch: expect 41'}{$IFEND}

  PThostFtdcPositionProfitAlgorithmField = ^TThostFtdcPositionProfitAlgorithmField;
  TThostFtdcPositionProfitAlgorithmField = record
    BrokerID: TThostFtdcBrokerIDType;
    AccountID: TThostFtdcAccountIDType;
    Algorithm: TThostFtdcAlgorithmType;
    Memo: TThostFtdcMemoType;
    CurrencyID: TThostFtdcCurrencyIDType;
  end;
  {$IF SizeOf(TThostFtdcPositionProfitAlgorithmField) <> 190}{$MESSAGE Error 'struct TThostFtdcPositionProfitAlgorithmField size mismatch: expect 190'}{$IFEND}

  PThostFtdcDiscountField = ^TThostFtdcDiscountField;
  TThostFtdcDiscountField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorRange: TThostFtdcInvestorRangeType;
    InvestorID: TThostFtdcInvestorIDType;
    Discount: TThostFtdcRatioType;
  end;
  {$IF SizeOf(TThostFtdcDiscountField) <> 40}{$MESSAGE Error 'struct TThostFtdcDiscountField size mismatch: expect 40'}{$IFEND}

  PThostFtdcQryTransferBankField = ^TThostFtdcQryTransferBankField;
  TThostFtdcQryTransferBankField = record
    BankID: TThostFtdcBankIDType;
    BankBrchID: TThostFtdcBankBrchIDType;
  end;
  {$IF SizeOf(TThostFtdcQryTransferBankField) <> 9}{$MESSAGE Error 'struct TThostFtdcQryTransferBankField size mismatch: expect 9'}{$IFEND}

  PThostFtdcTransferBankField = ^TThostFtdcTransferBankField;
  TThostFtdcTransferBankField = record
    BankID: TThostFtdcBankIDType;
    BankBrchID: TThostFtdcBankBrchIDType;
    BankName: TThostFtdcBankNameType;
    IsActive: TThostFtdcBoolType;
  end;
  {$IF SizeOf(TThostFtdcTransferBankField) <> 116}{$MESSAGE Error 'struct TThostFtdcTransferBankField size mismatch: expect 116'}{$IFEND}

  PThostFtdcQryInvestorPositionDetailField = ^TThostFtdcQryInvestorPositionDetailField;
  TThostFtdcQryInvestorPositionDetailField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryInvestorPositionDetailField) <> 162}{$MESSAGE Error 'struct TThostFtdcQryInvestorPositionDetailField size mismatch: expect 162'}{$IFEND}

  PThostFtdcInvestorPositionDetailField = ^TThostFtdcInvestorPositionDetailField;
  TThostFtdcInvestorPositionDetailField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    Direction: TThostFtdcDirectionType;
    OpenDate: TThostFtdcDateType;
    TradeID: TThostFtdcTradeIDType;
    Volume: TThostFtdcVolumeType;
    OpenPrice: TThostFtdcPriceType;
    TradingDay: TThostFtdcDateType;
    SettlementID: TThostFtdcSettlementIDType;
    TradeType: TThostFtdcTradeTypeType;
    reserve2: TThostFtdcOldInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    CloseProfitByDate: TThostFtdcMoneyType;
    CloseProfitByTrade: TThostFtdcMoneyType;
    PositionProfitByDate: TThostFtdcMoneyType;
    PositionProfitByTrade: TThostFtdcMoneyType;
    Margin: TThostFtdcMoneyType;
    ExchMargin: TThostFtdcMoneyType;
    MarginRateByMoney: TThostFtdcRatioType;
    MarginRateByVolume: TThostFtdcRatioType;
    LastSettlementPrice: TThostFtdcPriceType;
    SettlementPrice: TThostFtdcPriceType;
    CloseVolume: TThostFtdcVolumeType;
    CloseAmount: TThostFtdcMoneyType;
    TimeFirstVolume: TThostFtdcVolumeType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    SpecPosiType: TThostFtdcSpecPosiTypeType;
    InstrumentID: TThostFtdcInstrumentIDType;
    CombInstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcInvestorPositionDetailField) <> 448}{$MESSAGE Error 'struct TThostFtdcInvestorPositionDetailField size mismatch: expect 448'}{$IFEND}

  PThostFtdcTradingAccountPasswordField = ^TThostFtdcTradingAccountPasswordField;
  TThostFtdcTradingAccountPasswordField = record
    BrokerID: TThostFtdcBrokerIDType;
    AccountID: TThostFtdcAccountIDType;
    Password: TThostFtdcPasswordType;
    CurrencyID: TThostFtdcCurrencyIDType;
  end;
  {$IF SizeOf(TThostFtdcTradingAccountPasswordField) <> 69}{$MESSAGE Error 'struct TThostFtdcTradingAccountPasswordField size mismatch: expect 69'}{$IFEND}

  PThostFtdcMDTraderOfferField = ^TThostFtdcMDTraderOfferField;
  TThostFtdcMDTraderOfferField = record
    ExchangeID: TThostFtdcExchangeIDType;
    TraderID: TThostFtdcTraderIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    Password: TThostFtdcPasswordType;
    InstallID: TThostFtdcInstallIDType;
    OrderLocalID: TThostFtdcOrderLocalIDType;
    TraderConnectStatus: TThostFtdcTraderConnectStatusType;
    ConnectRequestDate: TThostFtdcDateType;
    ConnectRequestTime: TThostFtdcTimeType;
    LastReportDate: TThostFtdcDateType;
    LastReportTime: TThostFtdcTimeType;
    ConnectDate: TThostFtdcDateType;
    ConnectTime: TThostFtdcTimeType;
    StartDate: TThostFtdcDateType;
    StartTime: TThostFtdcTimeType;
    TradingDay: TThostFtdcDateType;
    BrokerID: TThostFtdcBrokerIDType;
    MaxTradeID: TThostFtdcTradeIDType;
    MaxOrderMessageReference: TThostFtdcReturnCodeType;
    OrderCancelAlg: TThostFtdcOrderCancelAlgType;
  end;
  {$IF SizeOf(TThostFtdcMDTraderOfferField) <> 224}{$MESSAGE Error 'struct TThostFtdcMDTraderOfferField size mismatch: expect 224'}{$IFEND}

  PThostFtdcQryMDTraderOfferField = ^TThostFtdcQryMDTraderOfferField;
  TThostFtdcQryMDTraderOfferField = record
    ExchangeID: TThostFtdcExchangeIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    TraderID: TThostFtdcTraderIDType;
  end;
  {$IF SizeOf(TThostFtdcQryMDTraderOfferField) <> 41}{$MESSAGE Error 'struct TThostFtdcQryMDTraderOfferField size mismatch: expect 41'}{$IFEND}

  PThostFtdcQryNoticeField = ^TThostFtdcQryNoticeField;
  TThostFtdcQryNoticeField = record
    BrokerID: TThostFtdcBrokerIDType;
  end;
  {$IF SizeOf(TThostFtdcQryNoticeField) <> 11}{$MESSAGE Error 'struct TThostFtdcQryNoticeField size mismatch: expect 11'}{$IFEND}

  PThostFtdcNoticeField = ^TThostFtdcNoticeField;
  TThostFtdcNoticeField = record
    BrokerID: TThostFtdcBrokerIDType;
    Content: TThostFtdcContentType;
    SequenceLabel: TThostFtdcSequenceLabelType;
  end;
  {$IF SizeOf(TThostFtdcNoticeField) <> 514}{$MESSAGE Error 'struct TThostFtdcNoticeField size mismatch: expect 514'}{$IFEND}

  PThostFtdcUserRightField = ^TThostFtdcUserRightField;
  TThostFtdcUserRightField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    UserRightType: TThostFtdcUserRightTypeType;
    IsForbidden: TThostFtdcBoolType;
  end;
  {$IF SizeOf(TThostFtdcUserRightField) <> 32}{$MESSAGE Error 'struct TThostFtdcUserRightField size mismatch: expect 32'}{$IFEND}

  PThostFtdcQrySettlementInfoConfirmField = ^TThostFtdcQrySettlementInfoConfirmField;
  TThostFtdcQrySettlementInfoConfirmField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    AccountID: TThostFtdcAccountIDType;
    CurrencyID: TThostFtdcCurrencyIDType;
  end;
  {$IF SizeOf(TThostFtdcQrySettlementInfoConfirmField) <> 41}{$MESSAGE Error 'struct TThostFtdcQrySettlementInfoConfirmField size mismatch: expect 41'}{$IFEND}

  PThostFtdcLoadSettlementInfoField = ^TThostFtdcLoadSettlementInfoField;
  TThostFtdcLoadSettlementInfoField = record
    BrokerID: TThostFtdcBrokerIDType;
  end;
  {$IF SizeOf(TThostFtdcLoadSettlementInfoField) <> 11}{$MESSAGE Error 'struct TThostFtdcLoadSettlementInfoField size mismatch: expect 11'}{$IFEND}

  PThostFtdcBrokerWithdrawAlgorithmField = ^TThostFtdcBrokerWithdrawAlgorithmField;
  TThostFtdcBrokerWithdrawAlgorithmField = record
    BrokerID: TThostFtdcBrokerIDType;
    WithdrawAlgorithm: TThostFtdcAlgorithmType;
    UsingRatio: TThostFtdcRatioType;
    IncludeCloseProfit: TThostFtdcIncludeCloseProfitType;
    AllWithoutTrade: TThostFtdcAllWithoutTradeType;
    AvailIncludeCloseProfit: TThostFtdcIncludeCloseProfitType;
    IsBrokerUserEvent: TThostFtdcBoolType;
    CurrencyID: TThostFtdcCurrencyIDType;
    FundMortgageRatio: TThostFtdcRatioType;
    BalanceAlgorithm: TThostFtdcBalanceAlgorithmType;
  end;
  {$IF SizeOf(TThostFtdcBrokerWithdrawAlgorithmField) <> 56}{$MESSAGE Error 'struct TThostFtdcBrokerWithdrawAlgorithmField size mismatch: expect 56'}{$IFEND}

  PThostFtdcTradingAccountPasswordUpdateV1Field = ^TThostFtdcTradingAccountPasswordUpdateV1Field;
  TThostFtdcTradingAccountPasswordUpdateV1Field = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    OldPassword: TThostFtdcPasswordType;
    NewPassword: TThostFtdcPasswordType;
  end;
  {$IF SizeOf(TThostFtdcTradingAccountPasswordUpdateV1Field) <> 106}{$MESSAGE Error 'struct TThostFtdcTradingAccountPasswordUpdateV1Field size mismatch: expect 106'}{$IFEND}

  PThostFtdcTradingAccountPasswordUpdateField = ^TThostFtdcTradingAccountPasswordUpdateField;
  TThostFtdcTradingAccountPasswordUpdateField = record
    BrokerID: TThostFtdcBrokerIDType;
    AccountID: TThostFtdcAccountIDType;
    OldPassword: TThostFtdcPasswordType;
    NewPassword: TThostFtdcPasswordType;
    CurrencyID: TThostFtdcCurrencyIDType;
  end;
  {$IF SizeOf(TThostFtdcTradingAccountPasswordUpdateField) <> 110}{$MESSAGE Error 'struct TThostFtdcTradingAccountPasswordUpdateField size mismatch: expect 110'}{$IFEND}

  PThostFtdcQryCombinationLegField = ^TThostFtdcQryCombinationLegField;
  TThostFtdcQryCombinationLegField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    LegID: TThostFtdcLegIDType;
    reserve2: TThostFtdcOldInstrumentIDType;
    CombInstrumentID: TThostFtdcInstrumentIDType;
    LegInstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryCombinationLegField) <> 232}{$MESSAGE Error 'struct TThostFtdcQryCombinationLegField size mismatch: expect 232'}{$IFEND}

  PThostFtdcQrySyncStatusField = ^TThostFtdcQrySyncStatusField;
  TThostFtdcQrySyncStatusField = record
    TradingDay: TThostFtdcDateType;
  end;
  {$IF SizeOf(TThostFtdcQrySyncStatusField) <> 9}{$MESSAGE Error 'struct TThostFtdcQrySyncStatusField size mismatch: expect 9'}{$IFEND}

  PThostFtdcCombinationLegField = ^TThostFtdcCombinationLegField;
  TThostFtdcCombinationLegField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    LegID: TThostFtdcLegIDType;
    reserve2: TThostFtdcOldInstrumentIDType;
    Direction: TThostFtdcDirectionType;
    LegMultiple: TThostFtdcLegMultipleType;
    ImplyLevel: TThostFtdcImplyLevelType;
    CombInstrumentID: TThostFtdcInstrumentIDType;
    LegInstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcCombinationLegField) <> 240}{$MESSAGE Error 'struct TThostFtdcCombinationLegField size mismatch: expect 240'}{$IFEND}

  PThostFtdcSyncStatusField = ^TThostFtdcSyncStatusField;
  TThostFtdcSyncStatusField = record
    TradingDay: TThostFtdcDateType;
    DataSyncStatus: TThostFtdcDataSyncStatusType;
  end;
  {$IF SizeOf(TThostFtdcSyncStatusField) <> 10}{$MESSAGE Error 'struct TThostFtdcSyncStatusField size mismatch: expect 10'}{$IFEND}

  PThostFtdcQryLinkManField = ^TThostFtdcQryLinkManField;
  TThostFtdcQryLinkManField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
  end;
  {$IF SizeOf(TThostFtdcQryLinkManField) <> 24}{$MESSAGE Error 'struct TThostFtdcQryLinkManField size mismatch: expect 24'}{$IFEND}

  PThostFtdcLinkManField = ^TThostFtdcLinkManField;
  TThostFtdcLinkManField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    PersonType: TThostFtdcPersonTypeType;
    IdentifiedCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    PersonName: TThostFtdcPartyNameType;
    Telephone: TThostFtdcTelephoneType;
    Address: TThostFtdcAddressType;
    ZipCode: TThostFtdcZipCodeType;
    Priority: TThostFtdcPriorityType;
    UOAZipCode: TThostFtdcUOAZipCodeType;
    PersonFullName: TThostFtdcInvestorFullNameType;
  end;
  {$IF SizeOf(TThostFtdcLinkManField) <> 424}{$MESSAGE Error 'struct TThostFtdcLinkManField size mismatch: expect 424'}{$IFEND}

  PThostFtdcQryBrokerUserEventField = ^TThostFtdcQryBrokerUserEventField;
  TThostFtdcQryBrokerUserEventField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    UserEventType: TThostFtdcUserEventTypeType;
  end;
  {$IF SizeOf(TThostFtdcQryBrokerUserEventField) <> 28}{$MESSAGE Error 'struct TThostFtdcQryBrokerUserEventField size mismatch: expect 28'}{$IFEND}

  PThostFtdcBrokerUserEventField = ^TThostFtdcBrokerUserEventField;
  TThostFtdcBrokerUserEventField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    UserEventType: TThostFtdcUserEventTypeType;
    EventSequenceNo: TThostFtdcSequenceNoType;
    EventDate: TThostFtdcDateType;
    EventTime: TThostFtdcTimeType;
    UserEventInfo: TThostFtdcUserEventInfoType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    DRIdentityID: TThostFtdcDRIdentityIDType;
    TradingDay: TThostFtdcDateType;
  end;
  {$IF SizeOf(TThostFtdcBrokerUserEventField) <> 1216}{$MESSAGE Error 'struct TThostFtdcBrokerUserEventField size mismatch: expect 1216'}{$IFEND}

  PThostFtdcQryContractBankField = ^TThostFtdcQryContractBankField;
  TThostFtdcQryContractBankField = record
    BrokerID: TThostFtdcBrokerIDType;
    BankID: TThostFtdcBankIDType;
    BankBrchID: TThostFtdcBankBrchIDType;
  end;
  {$IF SizeOf(TThostFtdcQryContractBankField) <> 20}{$MESSAGE Error 'struct TThostFtdcQryContractBankField size mismatch: expect 20'}{$IFEND}

  PThostFtdcContractBankField = ^TThostFtdcContractBankField;
  TThostFtdcContractBankField = record
    BrokerID: TThostFtdcBrokerIDType;
    BankID: TThostFtdcBankIDType;
    BankBrchID: TThostFtdcBankBrchIDType;
    BankName: TThostFtdcBankNameType;
    csrcBankID: TThostFtdcBankIDType;
  end;
  {$IF SizeOf(TThostFtdcContractBankField) <> 125}{$MESSAGE Error 'struct TThostFtdcContractBankField size mismatch: expect 125'}{$IFEND}

  PThostFtdcInvestorPositionCombineDetailField = ^TThostFtdcInvestorPositionCombineDetailField;
  TThostFtdcInvestorPositionCombineDetailField = record
    TradingDay: TThostFtdcDateType;
    OpenDate: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    SettlementID: TThostFtdcSettlementIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ComTradeID: TThostFtdcTradeIDType;
    TradeID: TThostFtdcTradeIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    Direction: TThostFtdcDirectionType;
    TotalAmt: TThostFtdcVolumeType;
    Margin: TThostFtdcMoneyType;
    ExchMargin: TThostFtdcMoneyType;
    MarginRateByMoney: TThostFtdcRatioType;
    MarginRateByVolume: TThostFtdcRatioType;
    LegID: TThostFtdcLegIDType;
    LegMultiple: TThostFtdcLegMultipleType;
    reserve2: TThostFtdcOldInstrumentIDType;
    TradeGroupID: TThostFtdcTradeGroupIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    CombInstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcInvestorPositionCombineDetailField) <> 392}{$MESSAGE Error 'struct TThostFtdcInvestorPositionCombineDetailField size mismatch: expect 392'}{$IFEND}

  PThostFtdcParkedOrderField = ^TThostFtdcParkedOrderField;
  TThostFtdcParkedOrderField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    OrderRef: TThostFtdcOrderRefType;
    UserID: TThostFtdcUserIDType;
    OrderPriceType: TThostFtdcOrderPriceTypeType;
    Direction: TThostFtdcDirectionType;
    CombOffsetFlag: TThostFtdcCombOffsetFlagType;
    CombHedgeFlag: TThostFtdcCombHedgeFlagType;
    LimitPrice: TThostFtdcPriceType;
    VolumeTotalOriginal: TThostFtdcVolumeType;
    TimeCondition: TThostFtdcTimeConditionType;
    GTDDate: TThostFtdcDateType;
    VolumeCondition: TThostFtdcVolumeConditionType;
    MinVolume: TThostFtdcVolumeType;
    ContingentCondition: TThostFtdcContingentConditionType;
    StopPrice: TThostFtdcPriceType;
    ForceCloseReason: TThostFtdcForceCloseReasonType;
    IsAutoSuspend: TThostFtdcBoolType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    RequestID: TThostFtdcRequestIDType;
    UserForceClose: TThostFtdcBoolType;
    ExchangeID: TThostFtdcExchangeIDType;
    ParkedOrderID: TThostFtdcParkedOrderIDType;
    UserType: TThostFtdcUserTypeType;
    Status: TThostFtdcParkedOrderStatusType;
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
    IsSwapOrder: TThostFtdcBoolType;
    AccountID: TThostFtdcAccountIDType;
    CurrencyID: TThostFtdcCurrencyIDType;
    ClientID: TThostFtdcClientIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    reserve2: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    InstrumentID: TThostFtdcInstrumentIDType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcParkedOrderField) <> 488}{$MESSAGE Error 'struct TThostFtdcParkedOrderField size mismatch: expect 488'}{$IFEND}

  PThostFtdcParkedOrderActionField = ^TThostFtdcParkedOrderActionField;
  TThostFtdcParkedOrderActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    OrderActionRef: TThostFtdcOrderActionRefType;
    OrderRef: TThostFtdcOrderRefType;
    RequestID: TThostFtdcRequestIDType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    OrderSysID: TThostFtdcOrderSysIDType;
    ActionFlag: TThostFtdcActionFlagType;
    LimitPrice: TThostFtdcPriceType;
    VolumeChange: TThostFtdcVolumeType;
    UserID: TThostFtdcUserIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ParkedOrderActionID: TThostFtdcParkedOrderActionIDType;
    UserType: TThostFtdcUserTypeType;
    Status: TThostFtdcParkedOrderStatusType;
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    reserve2: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    InstrumentID: TThostFtdcInstrumentIDType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcParkedOrderActionField) <> 424}{$MESSAGE Error 'struct TThostFtdcParkedOrderActionField size mismatch: expect 424'}{$IFEND}

  PThostFtdcQryParkedOrderField = ^TThostFtdcQryParkedOrderField;
  TThostFtdcQryParkedOrderField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryParkedOrderField) <> 162}{$MESSAGE Error 'struct TThostFtdcQryParkedOrderField size mismatch: expect 162'}{$IFEND}

  PThostFtdcQryParkedOrderActionField = ^TThostFtdcQryParkedOrderActionField;
  TThostFtdcQryParkedOrderActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryParkedOrderActionField) <> 162}{$MESSAGE Error 'struct TThostFtdcQryParkedOrderActionField size mismatch: expect 162'}{$IFEND}

  PThostFtdcRemoveParkedOrderField = ^TThostFtdcRemoveParkedOrderField;
  TThostFtdcRemoveParkedOrderField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ParkedOrderID: TThostFtdcParkedOrderIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
  end;
  {$IF SizeOf(TThostFtdcRemoveParkedOrderField) <> 54}{$MESSAGE Error 'struct TThostFtdcRemoveParkedOrderField size mismatch: expect 54'}{$IFEND}

  PThostFtdcRemoveParkedOrderActionField = ^TThostFtdcRemoveParkedOrderActionField;
  TThostFtdcRemoveParkedOrderActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ParkedOrderActionID: TThostFtdcParkedOrderActionIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
  end;
  {$IF SizeOf(TThostFtdcRemoveParkedOrderActionField) <> 54}{$MESSAGE Error 'struct TThostFtdcRemoveParkedOrderActionField size mismatch: expect 54'}{$IFEND}

  PThostFtdcInvestorWithdrawAlgorithmField = ^TThostFtdcInvestorWithdrawAlgorithmField;
  TThostFtdcInvestorWithdrawAlgorithmField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorRange: TThostFtdcInvestorRangeType;
    InvestorID: TThostFtdcInvestorIDType;
    UsingRatio: TThostFtdcRatioType;
    CurrencyID: TThostFtdcCurrencyIDType;
    FundMortgageRatio: TThostFtdcRatioType;
  end;
  {$IF SizeOf(TThostFtdcInvestorWithdrawAlgorithmField) <> 56}{$MESSAGE Error 'struct TThostFtdcInvestorWithdrawAlgorithmField size mismatch: expect 56'}{$IFEND}

  PThostFtdcQryInvestorPositionCombineDetailField = ^TThostFtdcQryInvestorPositionCombineDetailField;
  TThostFtdcQryInvestorPositionCombineDetailField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    CombInstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryInvestorPositionCombineDetailField) <> 162}{$MESSAGE Error 'struct TThostFtdcQryInvestorPositionCombineDetailField size mismatch: expect 162'}{$IFEND}

  PThostFtdcMarketDataAveragePriceField = ^TThostFtdcMarketDataAveragePriceField;
  TThostFtdcMarketDataAveragePriceField = record
    AveragePrice: TThostFtdcPriceType;
  end;
  {$IF SizeOf(TThostFtdcMarketDataAveragePriceField) <> 8}{$MESSAGE Error 'struct TThostFtdcMarketDataAveragePriceField size mismatch: expect 8'}{$IFEND}

  PThostFtdcVerifyInvestorPasswordField = ^TThostFtdcVerifyInvestorPasswordField;
  TThostFtdcVerifyInvestorPasswordField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    Password: TThostFtdcPasswordType;
  end;
  {$IF SizeOf(TThostFtdcVerifyInvestorPasswordField) <> 65}{$MESSAGE Error 'struct TThostFtdcVerifyInvestorPasswordField size mismatch: expect 65'}{$IFEND}

  PThostFtdcUserIPField = ^TThostFtdcUserIPField;
  TThostFtdcUserIPField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    reserve1: TThostFtdcOldIPAddressType;
    reserve2: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    IPAddress: TThostFtdcIPAddressType;
    IPMask: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcUserIPField) <> 146}{$MESSAGE Error 'struct TThostFtdcUserIPField size mismatch: expect 146'}{$IFEND}

  PThostFtdcTradingNoticeInfoField = ^TThostFtdcTradingNoticeInfoField;
  TThostFtdcTradingNoticeInfoField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    SendTime: TThostFtdcTimeType;
    FieldContent: TThostFtdcContentType;
    SequenceSeries: TThostFtdcSequenceSeriesType;
    SequenceNo: TThostFtdcSequenceNoType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
  end;
  {$IF SizeOf(TThostFtdcTradingNoticeInfoField) <> 560}{$MESSAGE Error 'struct TThostFtdcTradingNoticeInfoField size mismatch: expect 560'}{$IFEND}

  PThostFtdcTradingNoticeField = ^TThostFtdcTradingNoticeField;
  TThostFtdcTradingNoticeField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorRange: TThostFtdcInvestorRangeType;
    InvestorID: TThostFtdcInvestorIDType;
    SequenceSeries: TThostFtdcSequenceSeriesType;
    UserID: TThostFtdcUserIDType;
    SendTime: TThostFtdcTimeType;
    SequenceNo: TThostFtdcSequenceNoType;
    FieldContent: TThostFtdcContentType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
  end;
  {$IF SizeOf(TThostFtdcTradingNoticeField) <> 580}{$MESSAGE Error 'struct TThostFtdcTradingNoticeField size mismatch: expect 580'}{$IFEND}

  PThostFtdcQryTradingNoticeField = ^TThostFtdcQryTradingNoticeField;
  TThostFtdcQryTradingNoticeField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
  end;
  {$IF SizeOf(TThostFtdcQryTradingNoticeField) <> 41}{$MESSAGE Error 'struct TThostFtdcQryTradingNoticeField size mismatch: expect 41'}{$IFEND}

  PThostFtdcQryErrOrderField = ^TThostFtdcQryErrOrderField;
  TThostFtdcQryErrOrderField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
  end;
  {$IF SizeOf(TThostFtdcQryErrOrderField) <> 24}{$MESSAGE Error 'struct TThostFtdcQryErrOrderField size mismatch: expect 24'}{$IFEND}

  PThostFtdcErrOrderField = ^TThostFtdcErrOrderField;
  TThostFtdcErrOrderField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    OrderRef: TThostFtdcOrderRefType;
    UserID: TThostFtdcUserIDType;
    OrderPriceType: TThostFtdcOrderPriceTypeType;
    Direction: TThostFtdcDirectionType;
    CombOffsetFlag: TThostFtdcCombOffsetFlagType;
    CombHedgeFlag: TThostFtdcCombHedgeFlagType;
    LimitPrice: TThostFtdcPriceType;
    VolumeTotalOriginal: TThostFtdcVolumeType;
    TimeCondition: TThostFtdcTimeConditionType;
    GTDDate: TThostFtdcDateType;
    VolumeCondition: TThostFtdcVolumeConditionType;
    MinVolume: TThostFtdcVolumeType;
    ContingentCondition: TThostFtdcContingentConditionType;
    StopPrice: TThostFtdcPriceType;
    ForceCloseReason: TThostFtdcForceCloseReasonType;
    IsAutoSuspend: TThostFtdcBoolType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    RequestID: TThostFtdcRequestIDType;
    UserForceClose: TThostFtdcBoolType;
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
    IsSwapOrder: TThostFtdcBoolType;
    ExchangeID: TThostFtdcExchangeIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    AccountID: TThostFtdcAccountIDType;
    CurrencyID: TThostFtdcCurrencyIDType;
    ClientID: TThostFtdcClientIDType;
    reserve2: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    InstrumentID: TThostFtdcInstrumentIDType;
    IPAddress: TThostFtdcIPAddressType;
    OrderMemo: TThostFtdcOrderMemoType;
    SessionReqSeq: TThostFtdcSequenceNo12Type;
  end;
  {$IF SizeOf(TThostFtdcErrOrderField) <> 496}{$MESSAGE Error 'struct TThostFtdcErrOrderField size mismatch: expect 496'}{$IFEND}

  PThostFtdcErrorConditionalOrderField = ^TThostFtdcErrorConditionalOrderField;
  TThostFtdcErrorConditionalOrderField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    OrderRef: TThostFtdcOrderRefType;
    UserID: TThostFtdcUserIDType;
    OrderPriceType: TThostFtdcOrderPriceTypeType;
    Direction: TThostFtdcDirectionType;
    CombOffsetFlag: TThostFtdcCombOffsetFlagType;
    CombHedgeFlag: TThostFtdcCombHedgeFlagType;
    LimitPrice: TThostFtdcPriceType;
    VolumeTotalOriginal: TThostFtdcVolumeType;
    TimeCondition: TThostFtdcTimeConditionType;
    GTDDate: TThostFtdcDateType;
    VolumeCondition: TThostFtdcVolumeConditionType;
    MinVolume: TThostFtdcVolumeType;
    ContingentCondition: TThostFtdcContingentConditionType;
    StopPrice: TThostFtdcPriceType;
    ForceCloseReason: TThostFtdcForceCloseReasonType;
    IsAutoSuspend: TThostFtdcBoolType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    RequestID: TThostFtdcRequestIDType;
    OrderLocalID: TThostFtdcOrderLocalIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    reserve2: TThostFtdcOldExchangeInstIDType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    OrderSubmitStatus: TThostFtdcOrderSubmitStatusType;
    NotifySequence: TThostFtdcSequenceNoType;
    TradingDay: TThostFtdcDateType;
    SettlementID: TThostFtdcSettlementIDType;
    OrderSysID: TThostFtdcOrderSysIDType;
    OrderSource: TThostFtdcOrderSourceType;
    OrderStatus: TThostFtdcOrderStatusType;
    OrderType: TThostFtdcOrderTypeType;
    VolumeTraded: TThostFtdcVolumeType;
    VolumeTotal: TThostFtdcVolumeType;
    InsertDate: TThostFtdcDateType;
    InsertTime: TThostFtdcTimeType;
    ActiveTime: TThostFtdcTimeType;
    SuspendTime: TThostFtdcTimeType;
    UpdateTime: TThostFtdcTimeType;
    CancelTime: TThostFtdcTimeType;
    ActiveTraderID: TThostFtdcTraderIDType;
    ClearingPartID: TThostFtdcParticipantIDType;
    SequenceNo: TThostFtdcSequenceNoType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    UserProductInfo: TThostFtdcProductInfoType;
    StatusMsg: TThostFtdcErrorMsgType;
    UserForceClose: TThostFtdcBoolType;
    ActiveUserID: TThostFtdcUserIDType;
    BrokerOrderSeq: TThostFtdcSequenceNoType;
    RelativeOrderSysID: TThostFtdcOrderSysIDType;
    ZCETotalTradedVolume: TThostFtdcVolumeType;
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
    IsSwapOrder: TThostFtdcBoolType;
    BranchID: TThostFtdcBranchIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    AccountID: TThostFtdcAccountIDType;
    CurrencyID: TThostFtdcCurrencyIDType;
    reserve3: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    InstrumentID: TThostFtdcInstrumentIDType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcErrorConditionalOrderField) <> 944}{$MESSAGE Error 'struct TThostFtdcErrorConditionalOrderField size mismatch: expect 944'}{$IFEND}

  PThostFtdcQryErrOrderActionField = ^TThostFtdcQryErrOrderActionField;
  TThostFtdcQryErrOrderActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
  end;
  {$IF SizeOf(TThostFtdcQryErrOrderActionField) <> 24}{$MESSAGE Error 'struct TThostFtdcQryErrOrderActionField size mismatch: expect 24'}{$IFEND}

  PThostFtdcErrOrderActionField = ^TThostFtdcErrOrderActionField;
  TThostFtdcErrOrderActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    OrderActionRef: TThostFtdcOrderActionRefType;
    OrderRef: TThostFtdcOrderRefType;
    RequestID: TThostFtdcRequestIDType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    OrderSysID: TThostFtdcOrderSysIDType;
    ActionFlag: TThostFtdcActionFlagType;
    LimitPrice: TThostFtdcPriceType;
    VolumeChange: TThostFtdcVolumeType;
    ActionDate: TThostFtdcDateType;
    ActionTime: TThostFtdcTimeType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    OrderLocalID: TThostFtdcOrderLocalIDType;
    ActionLocalID: TThostFtdcOrderLocalIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    BusinessUnit: TThostFtdcBusinessUnitType;
    OrderActionStatus: TThostFtdcOrderActionStatusType;
    UserID: TThostFtdcUserIDType;
    StatusMsg: TThostFtdcErrorMsgType;
    reserve1: TThostFtdcOldInstrumentIDType;
    BranchID: TThostFtdcBranchIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    reserve2: TThostFtdcOldIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
    InstrumentID: TThostFtdcInstrumentIDType;
    IPAddress: TThostFtdcIPAddressType;
    OrderMemo: TThostFtdcOrderMemoType;
    SessionReqSeq: TThostFtdcSequenceNo12Type;
  end;
  {$IF SizeOf(TThostFtdcErrOrderActionField) <> 624}{$MESSAGE Error 'struct TThostFtdcErrOrderActionField size mismatch: expect 624'}{$IFEND}

  PThostFtdcQryExchangeSequenceField = ^TThostFtdcQryExchangeSequenceField;
  TThostFtdcQryExchangeSequenceField = record
    ExchangeID: TThostFtdcExchangeIDType;
  end;
  {$IF SizeOf(TThostFtdcQryExchangeSequenceField) <> 9}{$MESSAGE Error 'struct TThostFtdcQryExchangeSequenceField size mismatch: expect 9'}{$IFEND}

  PThostFtdcExchangeSequenceField = ^TThostFtdcExchangeSequenceField;
  TThostFtdcExchangeSequenceField = record
    ExchangeID: TThostFtdcExchangeIDType;
    SequenceNo: TThostFtdcSequenceNoType;
    MarketStatus: TThostFtdcInstrumentStatusType;
  end;
  {$IF SizeOf(TThostFtdcExchangeSequenceField) <> 20}{$MESSAGE Error 'struct TThostFtdcExchangeSequenceField size mismatch: expect 20'}{$IFEND}

  PThostFtdcQryMaxOrderVolumeWithPriceField = ^TThostFtdcQryMaxOrderVolumeWithPriceField;
  TThostFtdcQryMaxOrderVolumeWithPriceField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    Direction: TThostFtdcDirectionType;
    OffsetFlag: TThostFtdcOffsetFlagType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    MaxVolume: TThostFtdcVolumeType;
    Price: TThostFtdcPriceType;
    ExchangeID: TThostFtdcExchangeIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryMaxOrderVolumeWithPriceField) <> 184}{$MESSAGE Error 'struct TThostFtdcQryMaxOrderVolumeWithPriceField size mismatch: expect 184'}{$IFEND}

  PThostFtdcQryBrokerTradingParamsField = ^TThostFtdcQryBrokerTradingParamsField;
  TThostFtdcQryBrokerTradingParamsField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    CurrencyID: TThostFtdcCurrencyIDType;
    AccountID: TThostFtdcAccountIDType;
  end;
  {$IF SizeOf(TThostFtdcQryBrokerTradingParamsField) <> 41}{$MESSAGE Error 'struct TThostFtdcQryBrokerTradingParamsField size mismatch: expect 41'}{$IFEND}

  PThostFtdcBrokerTradingParamsField = ^TThostFtdcBrokerTradingParamsField;
  TThostFtdcBrokerTradingParamsField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    MarginPriceType: TThostFtdcMarginPriceTypeType;
    Algorithm: TThostFtdcAlgorithmType;
    AvailIncludeCloseProfit: TThostFtdcIncludeCloseProfitType;
    CurrencyID: TThostFtdcCurrencyIDType;
    OptionRoyaltyPriceType: TThostFtdcOptionRoyaltyPriceTypeType;
    AccountID: TThostFtdcAccountIDType;
  end;
  {$IF SizeOf(TThostFtdcBrokerTradingParamsField) <> 45}{$MESSAGE Error 'struct TThostFtdcBrokerTradingParamsField size mismatch: expect 45'}{$IFEND}

  PThostFtdcQryBrokerTradingAlgosField = ^TThostFtdcQryBrokerTradingAlgosField;
  TThostFtdcQryBrokerTradingAlgosField = record
    BrokerID: TThostFtdcBrokerIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryBrokerTradingAlgosField) <> 132}{$MESSAGE Error 'struct TThostFtdcQryBrokerTradingAlgosField size mismatch: expect 132'}{$IFEND}

  PThostFtdcBrokerTradingAlgosField = ^TThostFtdcBrokerTradingAlgosField;
  TThostFtdcBrokerTradingAlgosField = record
    BrokerID: TThostFtdcBrokerIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    HandlePositionAlgoID: TThostFtdcHandlePositionAlgoIDType;
    FindMarginRateAlgoID: TThostFtdcFindMarginRateAlgoIDType;
    HandleTradingAccountAlgoID: TThostFtdcHandleTradingAccountAlgoIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcBrokerTradingAlgosField) <> 135}{$MESSAGE Error 'struct TThostFtdcBrokerTradingAlgosField size mismatch: expect 135'}{$IFEND}

  PThostFtdcQueryBrokerDepositField = ^TThostFtdcQueryBrokerDepositField;
  TThostFtdcQueryBrokerDepositField = record
    BrokerID: TThostFtdcBrokerIDType;
    ExchangeID: TThostFtdcExchangeIDType;
  end;
  {$IF SizeOf(TThostFtdcQueryBrokerDepositField) <> 20}{$MESSAGE Error 'struct TThostFtdcQueryBrokerDepositField size mismatch: expect 20'}{$IFEND}

  PThostFtdcBrokerDepositField = ^TThostFtdcBrokerDepositField;
  TThostFtdcBrokerDepositField = record
    TradingDay: TThostFtdcTradeDateType;
    BrokerID: TThostFtdcBrokerIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    PreBalance: TThostFtdcMoneyType;
    CurrMargin: TThostFtdcMoneyType;
    CloseProfit: TThostFtdcMoneyType;
    Balance: TThostFtdcMoneyType;
    Deposit: TThostFtdcMoneyType;
    Withdraw: TThostFtdcMoneyType;
    Available: TThostFtdcMoneyType;
    Reserve: TThostFtdcMoneyType;
    FrozenMargin: TThostFtdcMoneyType;
  end;
  {$IF SizeOf(TThostFtdcBrokerDepositField) <> 112}{$MESSAGE Error 'struct TThostFtdcBrokerDepositField size mismatch: expect 112'}{$IFEND}

  PThostFtdcQryCFMMCBrokerKeyField = ^TThostFtdcQryCFMMCBrokerKeyField;
  TThostFtdcQryCFMMCBrokerKeyField = record
    BrokerID: TThostFtdcBrokerIDType;
  end;
  {$IF SizeOf(TThostFtdcQryCFMMCBrokerKeyField) <> 11}{$MESSAGE Error 'struct TThostFtdcQryCFMMCBrokerKeyField size mismatch: expect 11'}{$IFEND}

  PThostFtdcCFMMCBrokerKeyField = ^TThostFtdcCFMMCBrokerKeyField;
  TThostFtdcCFMMCBrokerKeyField = record
    BrokerID: TThostFtdcBrokerIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    CreateDate: TThostFtdcDateType;
    CreateTime: TThostFtdcTimeType;
    KeyID: TThostFtdcSequenceNoType;
    CurrentKey: TThostFtdcCFMMCKeyType;
    KeyKind: TThostFtdcCFMMCKeyKindType;
  end;
  {$IF SizeOf(TThostFtdcCFMMCBrokerKeyField) <> 68}{$MESSAGE Error 'struct TThostFtdcCFMMCBrokerKeyField size mismatch: expect 68'}{$IFEND}

  PThostFtdcCFMMCTradingAccountKeyField = ^TThostFtdcCFMMCTradingAccountKeyField;
  TThostFtdcCFMMCTradingAccountKeyField = record
    BrokerID: TThostFtdcBrokerIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    AccountID: TThostFtdcAccountIDType;
    KeyID: TThostFtdcSequenceNoType;
    CurrentKey: TThostFtdcCFMMCKeyType;
  end;
  {$IF SizeOf(TThostFtdcCFMMCTradingAccountKeyField) <> 64}{$MESSAGE Error 'struct TThostFtdcCFMMCTradingAccountKeyField size mismatch: expect 64'}{$IFEND}

  PThostFtdcQryCFMMCTradingAccountKeyField = ^TThostFtdcQryCFMMCTradingAccountKeyField;
  TThostFtdcQryCFMMCTradingAccountKeyField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
  end;
  {$IF SizeOf(TThostFtdcQryCFMMCTradingAccountKeyField) <> 24}{$MESSAGE Error 'struct TThostFtdcQryCFMMCTradingAccountKeyField size mismatch: expect 24'}{$IFEND}

  PThostFtdcBrokerUserOTPParamField = ^TThostFtdcBrokerUserOTPParamField;
  TThostFtdcBrokerUserOTPParamField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    OTPVendorsID: TThostFtdcOTPVendorsIDType;
    SerialNumber: TThostFtdcSerialNumberType;
    AuthKey: TThostFtdcAuthKeyType;
    LastDrift: TThostFtdcLastDriftType;
    LastSuccess: TThostFtdcLastSuccessType;
    OTPType: TThostFtdcOTPTypeType;
  end;
  {$IF SizeOf(TThostFtdcBrokerUserOTPParamField) <> 100}{$MESSAGE Error 'struct TThostFtdcBrokerUserOTPParamField size mismatch: expect 100'}{$IFEND}

  PThostFtdcManualSyncBrokerUserOTPField = ^TThostFtdcManualSyncBrokerUserOTPField;
  TThostFtdcManualSyncBrokerUserOTPField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    OTPType: TThostFtdcOTPTypeType;
    FirstOTP: TThostFtdcPasswordType;
    SecondOTP: TThostFtdcPasswordType;
  end;
  {$IF SizeOf(TThostFtdcManualSyncBrokerUserOTPField) <> 110}{$MESSAGE Error 'struct TThostFtdcManualSyncBrokerUserOTPField size mismatch: expect 110'}{$IFEND}

  PThostFtdcCommRateModelField = ^TThostFtdcCommRateModelField;
  TThostFtdcCommRateModelField = record
    BrokerID: TThostFtdcBrokerIDType;
    CommModelID: TThostFtdcInvestorIDType;
    CommModelName: TThostFtdcCommModelNameType;
  end;
  {$IF SizeOf(TThostFtdcCommRateModelField) <> 185}{$MESSAGE Error 'struct TThostFtdcCommRateModelField size mismatch: expect 185'}{$IFEND}

  PThostFtdcQryCommRateModelField = ^TThostFtdcQryCommRateModelField;
  TThostFtdcQryCommRateModelField = record
    BrokerID: TThostFtdcBrokerIDType;
    CommModelID: TThostFtdcInvestorIDType;
  end;
  {$IF SizeOf(TThostFtdcQryCommRateModelField) <> 24}{$MESSAGE Error 'struct TThostFtdcQryCommRateModelField size mismatch: expect 24'}{$IFEND}

  PThostFtdcMarginModelField = ^TThostFtdcMarginModelField;
  TThostFtdcMarginModelField = record
    BrokerID: TThostFtdcBrokerIDType;
    MarginModelID: TThostFtdcInvestorIDType;
    MarginModelName: TThostFtdcCommModelNameType;
  end;
  {$IF SizeOf(TThostFtdcMarginModelField) <> 185}{$MESSAGE Error 'struct TThostFtdcMarginModelField size mismatch: expect 185'}{$IFEND}

  PThostFtdcQryMarginModelField = ^TThostFtdcQryMarginModelField;
  TThostFtdcQryMarginModelField = record
    BrokerID: TThostFtdcBrokerIDType;
    MarginModelID: TThostFtdcInvestorIDType;
  end;
  {$IF SizeOf(TThostFtdcQryMarginModelField) <> 24}{$MESSAGE Error 'struct TThostFtdcQryMarginModelField size mismatch: expect 24'}{$IFEND}

  PThostFtdcEWarrantOffsetField = ^TThostFtdcEWarrantOffsetField;
  TThostFtdcEWarrantOffsetField = record
    TradingDay: TThostFtdcTradeDateType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    Direction: TThostFtdcDirectionType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    Volume: TThostFtdcVolumeType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcEWarrantOffsetField) <> 180}{$MESSAGE Error 'struct TThostFtdcEWarrantOffsetField size mismatch: expect 180'}{$IFEND}

  PThostFtdcQryEWarrantOffsetField = ^TThostFtdcQryEWarrantOffsetField;
  TThostFtdcQryEWarrantOffsetField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryEWarrantOffsetField) <> 162}{$MESSAGE Error 'struct TThostFtdcQryEWarrantOffsetField size mismatch: expect 162'}{$IFEND}

  PThostFtdcQryInvestorProductGroupMarginField = ^TThostFtdcQryInvestorProductGroupMarginField;
  TThostFtdcQryInvestorProductGroupMarginField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    ExchangeID: TThostFtdcExchangeIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    ProductGroupID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryInvestorProductGroupMarginField) <> 163}{$MESSAGE Error 'struct TThostFtdcQryInvestorProductGroupMarginField size mismatch: expect 163'}{$IFEND}

  PThostFtdcInvestorProductGroupMarginField = ^TThostFtdcInvestorProductGroupMarginField;
  TThostFtdcInvestorProductGroupMarginField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    TradingDay: TThostFtdcDateType;
    SettlementID: TThostFtdcSettlementIDType;
    FrozenMargin: TThostFtdcMoneyType;
    LongFrozenMargin: TThostFtdcMoneyType;
    ShortFrozenMargin: TThostFtdcMoneyType;
    UseMargin: TThostFtdcMoneyType;
    LongUseMargin: TThostFtdcMoneyType;
    ShortUseMargin: TThostFtdcMoneyType;
    ExchMargin: TThostFtdcMoneyType;
    LongExchMargin: TThostFtdcMoneyType;
    ShortExchMargin: TThostFtdcMoneyType;
    CloseProfit: TThostFtdcMoneyType;
    FrozenCommission: TThostFtdcMoneyType;
    Commission: TThostFtdcMoneyType;
    FrozenCash: TThostFtdcMoneyType;
    CashIn: TThostFtdcMoneyType;
    PositionProfit: TThostFtdcMoneyType;
    OffsetAmount: TThostFtdcMoneyType;
    LongOffsetAmount: TThostFtdcMoneyType;
    ShortOffsetAmount: TThostFtdcMoneyType;
    ExchOffsetAmount: TThostFtdcMoneyType;
    LongExchOffsetAmount: TThostFtdcMoneyType;
    ShortExchOffsetAmount: TThostFtdcMoneyType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    ExchangeID: TThostFtdcExchangeIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    ProductGroupID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcInvestorProductGroupMarginField) <> 352}{$MESSAGE Error 'struct TThostFtdcInvestorProductGroupMarginField size mismatch: expect 352'}{$IFEND}

  PThostFtdcQueryCFMMCTradingAccountTokenField = ^TThostFtdcQueryCFMMCTradingAccountTokenField;
  TThostFtdcQueryCFMMCTradingAccountTokenField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
  end;
  {$IF SizeOf(TThostFtdcQueryCFMMCTradingAccountTokenField) <> 41}{$MESSAGE Error 'struct TThostFtdcQueryCFMMCTradingAccountTokenField size mismatch: expect 41'}{$IFEND}

  PThostFtdcCFMMCTradingAccountTokenField = ^TThostFtdcCFMMCTradingAccountTokenField;
  TThostFtdcCFMMCTradingAccountTokenField = record
    BrokerID: TThostFtdcBrokerIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    AccountID: TThostFtdcAccountIDType;
    KeyID: TThostFtdcSequenceNoType;
    Token: TThostFtdcCFMMCTokenType;
  end;
  {$IF SizeOf(TThostFtdcCFMMCTradingAccountTokenField) <> 64}{$MESSAGE Error 'struct TThostFtdcCFMMCTradingAccountTokenField size mismatch: expect 64'}{$IFEND}

  PThostFtdcQryProductGroupField = ^TThostFtdcQryProductGroupField;
  TThostFtdcQryProductGroupField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ProductID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryProductGroupField) <> 121}{$MESSAGE Error 'struct TThostFtdcQryProductGroupField size mismatch: expect 121'}{$IFEND}

  PThostFtdcProductGroupField = ^TThostFtdcProductGroupField;
  TThostFtdcProductGroupField = record
    reserve1: TThostFtdcOldInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    reserve2: TThostFtdcOldInstrumentIDType;
    ProductID: TThostFtdcInstrumentIDType;
    ProductGroupID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcProductGroupField) <> 233}{$MESSAGE Error 'struct TThostFtdcProductGroupField size mismatch: expect 233'}{$IFEND}

  PThostFtdcBulletinField = ^TThostFtdcBulletinField;
  TThostFtdcBulletinField = record
    ExchangeID: TThostFtdcExchangeIDType;
    TradingDay: TThostFtdcDateType;
    BulletinID: TThostFtdcBulletinIDType;
    SequenceNo: TThostFtdcSequenceNoType;
    NewsType: TThostFtdcNewsTypeType;
    NewsUrgency: TThostFtdcNewsUrgencyType;
    SendTime: TThostFtdcTimeType;
    Abstract: TThostFtdcAbstractType;
    ComeFrom: TThostFtdcComeFromType;
    Content: TThostFtdcContentType;
    URLLink: TThostFtdcURLLinkType;
    MarketID: TThostFtdcMarketIDType;
  end;
  {$IF SizeOf(TThostFtdcBulletinField) <> 876}{$MESSAGE Error 'struct TThostFtdcBulletinField size mismatch: expect 876'}{$IFEND}

  PThostFtdcQryBulletinField = ^TThostFtdcQryBulletinField;
  TThostFtdcQryBulletinField = record
    ExchangeID: TThostFtdcExchangeIDType;
    BulletinID: TThostFtdcBulletinIDType;
    SequenceNo: TThostFtdcSequenceNoType;
    NewsType: TThostFtdcNewsTypeType;
    NewsUrgency: TThostFtdcNewsUrgencyType;
  end;
  {$IF SizeOf(TThostFtdcQryBulletinField) <> 24}{$MESSAGE Error 'struct TThostFtdcQryBulletinField size mismatch: expect 24'}{$IFEND}

  PThostFtdcMulticastInstrumentField = ^TThostFtdcMulticastInstrumentField;
  TThostFtdcMulticastInstrumentField = record
    TopicID: TThostFtdcInstallIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    InstrumentNo: TThostFtdcInstallIDType;
    CodePrice: TThostFtdcPriceType;
    VolumeMultiple: TThostFtdcVolumeMultipleType;
    PriceTick: TThostFtdcPriceType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcMulticastInstrumentField) <> 152}{$MESSAGE Error 'struct TThostFtdcMulticastInstrumentField size mismatch: expect 152'}{$IFEND}

  PThostFtdcQryMulticastInstrumentField = ^TThostFtdcQryMulticastInstrumentField;
  TThostFtdcQryMulticastInstrumentField = record
    TopicID: TThostFtdcInstallIDType;
    reserve1: TThostFtdcOldInstrumentIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryMulticastInstrumentField) <> 116}{$MESSAGE Error 'struct TThostFtdcQryMulticastInstrumentField size mismatch: expect 116'}{$IFEND}

  PThostFtdcAppIDAuthAssignField = ^TThostFtdcAppIDAuthAssignField;
  TThostFtdcAppIDAuthAssignField = record
    BrokerID: TThostFtdcBrokerIDType;
    AppID: TThostFtdcAppIDType;
    DRIdentityID: TThostFtdcDRIdentityIDType;
  end;
  {$IF SizeOf(TThostFtdcAppIDAuthAssignField) <> 48}{$MESSAGE Error 'struct TThostFtdcAppIDAuthAssignField size mismatch: expect 48'}{$IFEND}

  PThostFtdcReqOpenAccountField = ^TThostFtdcReqOpenAccountField;
  TThostFtdcReqOpenAccountField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    CustomerName: TThostFtdcIndividualNameType;
    IdCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    Gender: TThostFtdcGenderType;
    CountryCode: TThostFtdcCountryCodeType;
    CustType: TThostFtdcCustTypeType;
    Address: TThostFtdcAddressType;
    ZipCode: TThostFtdcZipCodeType;
    Telephone: TThostFtdcTelephoneType;
    MobilePhone: TThostFtdcMobilePhoneType;
    Fax: TThostFtdcFaxType;
    EMail: TThostFtdcEMailType;
    MoneyAccountStatus: TThostFtdcMoneyAccountStatusType;
    BankAccount: TThostFtdcBankAccountType;
    BankPassWord: TThostFtdcPasswordType;
    AccountID: TThostFtdcAccountIDType;
    Password: TThostFtdcPasswordType;
    InstallID: TThostFtdcInstallIDType;
    VerifyCertNoFlag: TThostFtdcYesNoIndicatorType;
    CurrencyID: TThostFtdcCurrencyIDType;
    CashExchangeCode: TThostFtdcCashExchangeCodeType;
    Digest: TThostFtdcDigestType;
    BankAccType: TThostFtdcBankAccTypeType;
    DeviceID: TThostFtdcDeviceIDType;
    BankSecuAccType: TThostFtdcBankAccTypeType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    BankSecuAcc: TThostFtdcBankAccountType;
    BankPwdFlag: TThostFtdcPwdFlagType;
    SecuPwdFlag: TThostFtdcPwdFlagType;
    OperNo: TThostFtdcOperNoType;
    TID: TThostFtdcTIDType;
    UserID: TThostFtdcUserIDType;
    LongCustomerName: TThostFtdcLongIndividualNameType;
  end;
  {$IF SizeOf(TThostFtdcReqOpenAccountField) <> 956}{$MESSAGE Error 'struct TThostFtdcReqOpenAccountField size mismatch: expect 956'}{$IFEND}

  PThostFtdcReqCancelAccountField = ^TThostFtdcReqCancelAccountField;
  TThostFtdcReqCancelAccountField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    CustomerName: TThostFtdcIndividualNameType;
    IdCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    Gender: TThostFtdcGenderType;
    CountryCode: TThostFtdcCountryCodeType;
    CustType: TThostFtdcCustTypeType;
    Address: TThostFtdcAddressType;
    ZipCode: TThostFtdcZipCodeType;
    Telephone: TThostFtdcTelephoneType;
    MobilePhone: TThostFtdcMobilePhoneType;
    Fax: TThostFtdcFaxType;
    EMail: TThostFtdcEMailType;
    MoneyAccountStatus: TThostFtdcMoneyAccountStatusType;
    BankAccount: TThostFtdcBankAccountType;
    BankPassWord: TThostFtdcPasswordType;
    AccountID: TThostFtdcAccountIDType;
    Password: TThostFtdcPasswordType;
    InstallID: TThostFtdcInstallIDType;
    VerifyCertNoFlag: TThostFtdcYesNoIndicatorType;
    CurrencyID: TThostFtdcCurrencyIDType;
    CashExchangeCode: TThostFtdcCashExchangeCodeType;
    Digest: TThostFtdcDigestType;
    BankAccType: TThostFtdcBankAccTypeType;
    DeviceID: TThostFtdcDeviceIDType;
    BankSecuAccType: TThostFtdcBankAccTypeType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    BankSecuAcc: TThostFtdcBankAccountType;
    BankPwdFlag: TThostFtdcPwdFlagType;
    SecuPwdFlag: TThostFtdcPwdFlagType;
    OperNo: TThostFtdcOperNoType;
    TID: TThostFtdcTIDType;
    UserID: TThostFtdcUserIDType;
    LongCustomerName: TThostFtdcLongIndividualNameType;
  end;
  {$IF SizeOf(TThostFtdcReqCancelAccountField) <> 956}{$MESSAGE Error 'struct TThostFtdcReqCancelAccountField size mismatch: expect 956'}{$IFEND}

  PThostFtdcReqChangeAccountField = ^TThostFtdcReqChangeAccountField;
  TThostFtdcReqChangeAccountField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    CustomerName: TThostFtdcIndividualNameType;
    IdCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    Gender: TThostFtdcGenderType;
    CountryCode: TThostFtdcCountryCodeType;
    CustType: TThostFtdcCustTypeType;
    Address: TThostFtdcAddressType;
    ZipCode: TThostFtdcZipCodeType;
    Telephone: TThostFtdcTelephoneType;
    MobilePhone: TThostFtdcMobilePhoneType;
    Fax: TThostFtdcFaxType;
    EMail: TThostFtdcEMailType;
    MoneyAccountStatus: TThostFtdcMoneyAccountStatusType;
    BankAccount: TThostFtdcBankAccountType;
    BankPassWord: TThostFtdcPasswordType;
    NewBankAccount: TThostFtdcBankAccountType;
    NewBankPassWord: TThostFtdcPasswordType;
    AccountID: TThostFtdcAccountIDType;
    Password: TThostFtdcPasswordType;
    BankAccType: TThostFtdcBankAccTypeType;
    InstallID: TThostFtdcInstallIDType;
    VerifyCertNoFlag: TThostFtdcYesNoIndicatorType;
    CurrencyID: TThostFtdcCurrencyIDType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    BankPwdFlag: TThostFtdcPwdFlagType;
    SecuPwdFlag: TThostFtdcPwdFlagType;
    TID: TThostFtdcTIDType;
    Digest: TThostFtdcDigestType;
    LongCustomerName: TThostFtdcLongIndividualNameType;
  end;
  {$IF SizeOf(TThostFtdcReqChangeAccountField) <> 960}{$MESSAGE Error 'struct TThostFtdcReqChangeAccountField size mismatch: expect 960'}{$IFEND}

  PThostFtdcReqTransferField = ^TThostFtdcReqTransferField;
  TThostFtdcReqTransferField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    CustomerName: TThostFtdcIndividualNameType;
    IdCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    CustType: TThostFtdcCustTypeType;
    BankAccount: TThostFtdcBankAccountType;
    BankPassWord: TThostFtdcPasswordType;
    AccountID: TThostFtdcAccountIDType;
    Password: TThostFtdcPasswordType;
    InstallID: TThostFtdcInstallIDType;
    FutureSerial: TThostFtdcFutureSerialType;
    UserID: TThostFtdcUserIDType;
    VerifyCertNoFlag: TThostFtdcYesNoIndicatorType;
    CurrencyID: TThostFtdcCurrencyIDType;
    TradeAmount: TThostFtdcTradeAmountType;
    FutureFetchAmount: TThostFtdcTradeAmountType;
    FeePayFlag: TThostFtdcFeePayFlagType;
    CustFee: TThostFtdcCustFeeType;
    BrokerFee: TThostFtdcFutureFeeType;
    Message: TThostFtdcAddInfoType;
    Digest: TThostFtdcDigestType;
    BankAccType: TThostFtdcBankAccTypeType;
    DeviceID: TThostFtdcDeviceIDType;
    BankSecuAccType: TThostFtdcBankAccTypeType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    BankSecuAcc: TThostFtdcBankAccountType;
    BankPwdFlag: TThostFtdcPwdFlagType;
    SecuPwdFlag: TThostFtdcPwdFlagType;
    OperNo: TThostFtdcOperNoType;
    RequestID: TThostFtdcRequestIDType;
    TID: TThostFtdcTIDType;
    TransferStatus: TThostFtdcTransferStatusType;
    LongCustomerName: TThostFtdcLongIndividualNameType;
  end;
  {$IF SizeOf(TThostFtdcReqTransferField) <> 864}{$MESSAGE Error 'struct TThostFtdcReqTransferField size mismatch: expect 864'}{$IFEND}

  PThostFtdcRspTransferField = ^TThostFtdcRspTransferField;
  TThostFtdcRspTransferField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    CustomerName: TThostFtdcIndividualNameType;
    IdCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    CustType: TThostFtdcCustTypeType;
    BankAccount: TThostFtdcBankAccountType;
    BankPassWord: TThostFtdcPasswordType;
    AccountID: TThostFtdcAccountIDType;
    Password: TThostFtdcPasswordType;
    InstallID: TThostFtdcInstallIDType;
    FutureSerial: TThostFtdcFutureSerialType;
    UserID: TThostFtdcUserIDType;
    VerifyCertNoFlag: TThostFtdcYesNoIndicatorType;
    CurrencyID: TThostFtdcCurrencyIDType;
    TradeAmount: TThostFtdcTradeAmountType;
    FutureFetchAmount: TThostFtdcTradeAmountType;
    FeePayFlag: TThostFtdcFeePayFlagType;
    CustFee: TThostFtdcCustFeeType;
    BrokerFee: TThostFtdcFutureFeeType;
    Message: TThostFtdcAddInfoType;
    Digest: TThostFtdcDigestType;
    BankAccType: TThostFtdcBankAccTypeType;
    DeviceID: TThostFtdcDeviceIDType;
    BankSecuAccType: TThostFtdcBankAccTypeType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    BankSecuAcc: TThostFtdcBankAccountType;
    BankPwdFlag: TThostFtdcPwdFlagType;
    SecuPwdFlag: TThostFtdcPwdFlagType;
    OperNo: TThostFtdcOperNoType;
    RequestID: TThostFtdcRequestIDType;
    TID: TThostFtdcTIDType;
    TransferStatus: TThostFtdcTransferStatusType;
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
    LongCustomerName: TThostFtdcLongIndividualNameType;
  end;
  {$IF SizeOf(TThostFtdcRspTransferField) <> 952}{$MESSAGE Error 'struct TThostFtdcRspTransferField size mismatch: expect 952'}{$IFEND}

  PThostFtdcReqRepealField = ^TThostFtdcReqRepealField;
  TThostFtdcReqRepealField = record
    RepealTimeInterval: TThostFtdcRepealTimeIntervalType;
    RepealedTimes: TThostFtdcRepealedTimesType;
    BankRepealFlag: TThostFtdcBankRepealFlagType;
    BrokerRepealFlag: TThostFtdcBrokerRepealFlagType;
    PlateRepealSerial: TThostFtdcPlateSerialType;
    BankRepealSerial: TThostFtdcBankSerialType;
    FutureRepealSerial: TThostFtdcFutureSerialType;
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    CustomerName: TThostFtdcIndividualNameType;
    IdCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    CustType: TThostFtdcCustTypeType;
    BankAccount: TThostFtdcBankAccountType;
    BankPassWord: TThostFtdcPasswordType;
    AccountID: TThostFtdcAccountIDType;
    Password: TThostFtdcPasswordType;
    InstallID: TThostFtdcInstallIDType;
    FutureSerial: TThostFtdcFutureSerialType;
    UserID: TThostFtdcUserIDType;
    VerifyCertNoFlag: TThostFtdcYesNoIndicatorType;
    CurrencyID: TThostFtdcCurrencyIDType;
    TradeAmount: TThostFtdcTradeAmountType;
    FutureFetchAmount: TThostFtdcTradeAmountType;
    FeePayFlag: TThostFtdcFeePayFlagType;
    CustFee: TThostFtdcCustFeeType;
    BrokerFee: TThostFtdcFutureFeeType;
    Message: TThostFtdcAddInfoType;
    Digest: TThostFtdcDigestType;
    BankAccType: TThostFtdcBankAccTypeType;
    DeviceID: TThostFtdcDeviceIDType;
    BankSecuAccType: TThostFtdcBankAccTypeType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    BankSecuAcc: TThostFtdcBankAccountType;
    BankPwdFlag: TThostFtdcPwdFlagType;
    SecuPwdFlag: TThostFtdcPwdFlagType;
    OperNo: TThostFtdcOperNoType;
    RequestID: TThostFtdcRequestIDType;
    TID: TThostFtdcTIDType;
    TransferStatus: TThostFtdcTransferStatusType;
    LongCustomerName: TThostFtdcLongIndividualNameType;
  end;
  {$IF SizeOf(TThostFtdcReqRepealField) <> 904}{$MESSAGE Error 'struct TThostFtdcReqRepealField size mismatch: expect 904'}{$IFEND}

  PThostFtdcRspRepealField = ^TThostFtdcRspRepealField;
  TThostFtdcRspRepealField = record
    RepealTimeInterval: TThostFtdcRepealTimeIntervalType;
    RepealedTimes: TThostFtdcRepealedTimesType;
    BankRepealFlag: TThostFtdcBankRepealFlagType;
    BrokerRepealFlag: TThostFtdcBrokerRepealFlagType;
    PlateRepealSerial: TThostFtdcPlateSerialType;
    BankRepealSerial: TThostFtdcBankSerialType;
    FutureRepealSerial: TThostFtdcFutureSerialType;
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    CustomerName: TThostFtdcIndividualNameType;
    IdCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    CustType: TThostFtdcCustTypeType;
    BankAccount: TThostFtdcBankAccountType;
    BankPassWord: TThostFtdcPasswordType;
    AccountID: TThostFtdcAccountIDType;
    Password: TThostFtdcPasswordType;
    InstallID: TThostFtdcInstallIDType;
    FutureSerial: TThostFtdcFutureSerialType;
    UserID: TThostFtdcUserIDType;
    VerifyCertNoFlag: TThostFtdcYesNoIndicatorType;
    CurrencyID: TThostFtdcCurrencyIDType;
    TradeAmount: TThostFtdcTradeAmountType;
    FutureFetchAmount: TThostFtdcTradeAmountType;
    FeePayFlag: TThostFtdcFeePayFlagType;
    CustFee: TThostFtdcCustFeeType;
    BrokerFee: TThostFtdcFutureFeeType;
    Message: TThostFtdcAddInfoType;
    Digest: TThostFtdcDigestType;
    BankAccType: TThostFtdcBankAccTypeType;
    DeviceID: TThostFtdcDeviceIDType;
    BankSecuAccType: TThostFtdcBankAccTypeType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    BankSecuAcc: TThostFtdcBankAccountType;
    BankPwdFlag: TThostFtdcPwdFlagType;
    SecuPwdFlag: TThostFtdcPwdFlagType;
    OperNo: TThostFtdcOperNoType;
    RequestID: TThostFtdcRequestIDType;
    TID: TThostFtdcTIDType;
    TransferStatus: TThostFtdcTransferStatusType;
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
    LongCustomerName: TThostFtdcLongIndividualNameType;
  end;
  {$IF SizeOf(TThostFtdcRspRepealField) <> 992}{$MESSAGE Error 'struct TThostFtdcRspRepealField size mismatch: expect 992'}{$IFEND}

  PThostFtdcReqQueryAccountField = ^TThostFtdcReqQueryAccountField;
  TThostFtdcReqQueryAccountField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    CustomerName: TThostFtdcIndividualNameType;
    IdCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    CustType: TThostFtdcCustTypeType;
    BankAccount: TThostFtdcBankAccountType;
    BankPassWord: TThostFtdcPasswordType;
    AccountID: TThostFtdcAccountIDType;
    Password: TThostFtdcPasswordType;
    FutureSerial: TThostFtdcFutureSerialType;
    InstallID: TThostFtdcInstallIDType;
    UserID: TThostFtdcUserIDType;
    VerifyCertNoFlag: TThostFtdcYesNoIndicatorType;
    CurrencyID: TThostFtdcCurrencyIDType;
    Digest: TThostFtdcDigestType;
    BankAccType: TThostFtdcBankAccTypeType;
    DeviceID: TThostFtdcDeviceIDType;
    BankSecuAccType: TThostFtdcBankAccTypeType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    BankSecuAcc: TThostFtdcBankAccountType;
    BankPwdFlag: TThostFtdcPwdFlagType;
    SecuPwdFlag: TThostFtdcPwdFlagType;
    OperNo: TThostFtdcOperNoType;
    RequestID: TThostFtdcRequestIDType;
    TID: TThostFtdcTIDType;
    LongCustomerName: TThostFtdcLongIndividualNameType;
  end;
  {$IF SizeOf(TThostFtdcReqQueryAccountField) <> 688}{$MESSAGE Error 'struct TThostFtdcReqQueryAccountField size mismatch: expect 688'}{$IFEND}

  PThostFtdcRspQueryAccountField = ^TThostFtdcRspQueryAccountField;
  TThostFtdcRspQueryAccountField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    CustomerName: TThostFtdcIndividualNameType;
    IdCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    CustType: TThostFtdcCustTypeType;
    BankAccount: TThostFtdcBankAccountType;
    BankPassWord: TThostFtdcPasswordType;
    AccountID: TThostFtdcAccountIDType;
    Password: TThostFtdcPasswordType;
    FutureSerial: TThostFtdcFutureSerialType;
    InstallID: TThostFtdcInstallIDType;
    UserID: TThostFtdcUserIDType;
    VerifyCertNoFlag: TThostFtdcYesNoIndicatorType;
    CurrencyID: TThostFtdcCurrencyIDType;
    Digest: TThostFtdcDigestType;
    BankAccType: TThostFtdcBankAccTypeType;
    DeviceID: TThostFtdcDeviceIDType;
    BankSecuAccType: TThostFtdcBankAccTypeType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    BankSecuAcc: TThostFtdcBankAccountType;
    BankPwdFlag: TThostFtdcPwdFlagType;
    SecuPwdFlag: TThostFtdcPwdFlagType;
    OperNo: TThostFtdcOperNoType;
    RequestID: TThostFtdcRequestIDType;
    TID: TThostFtdcTIDType;
    BankUseAmount: TThostFtdcTradeAmountType;
    BankFetchAmount: TThostFtdcTradeAmountType;
    LongCustomerName: TThostFtdcLongIndividualNameType;
  end;
  {$IF SizeOf(TThostFtdcRspQueryAccountField) <> 712}{$MESSAGE Error 'struct TThostFtdcRspQueryAccountField size mismatch: expect 712'}{$IFEND}

  PThostFtdcFutureSignIOField = ^TThostFtdcFutureSignIOField;
  TThostFtdcFutureSignIOField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    InstallID: TThostFtdcInstallIDType;
    UserID: TThostFtdcUserIDType;
    Digest: TThostFtdcDigestType;
    CurrencyID: TThostFtdcCurrencyIDType;
    DeviceID: TThostFtdcDeviceIDType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    OperNo: TThostFtdcOperNoType;
    RequestID: TThostFtdcRequestIDType;
    TID: TThostFtdcTIDType;
  end;
  {$IF SizeOf(TThostFtdcFutureSignIOField) <> 236}{$MESSAGE Error 'struct TThostFtdcFutureSignIOField size mismatch: expect 236'}{$IFEND}

  PThostFtdcRspFutureSignInField = ^TThostFtdcRspFutureSignInField;
  TThostFtdcRspFutureSignInField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    InstallID: TThostFtdcInstallIDType;
    UserID: TThostFtdcUserIDType;
    Digest: TThostFtdcDigestType;
    CurrencyID: TThostFtdcCurrencyIDType;
    DeviceID: TThostFtdcDeviceIDType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    OperNo: TThostFtdcOperNoType;
    RequestID: TThostFtdcRequestIDType;
    TID: TThostFtdcTIDType;
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
    PinKey: TThostFtdcPasswordKeyType;
    MacKey: TThostFtdcPasswordKeyType;
  end;
  {$IF SizeOf(TThostFtdcRspFutureSignInField) <> 580}{$MESSAGE Error 'struct TThostFtdcRspFutureSignInField size mismatch: expect 580'}{$IFEND}

  PThostFtdcReqFutureSignOutField = ^TThostFtdcReqFutureSignOutField;
  TThostFtdcReqFutureSignOutField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    InstallID: TThostFtdcInstallIDType;
    UserID: TThostFtdcUserIDType;
    Digest: TThostFtdcDigestType;
    CurrencyID: TThostFtdcCurrencyIDType;
    DeviceID: TThostFtdcDeviceIDType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    OperNo: TThostFtdcOperNoType;
    RequestID: TThostFtdcRequestIDType;
    TID: TThostFtdcTIDType;
  end;
  {$IF SizeOf(TThostFtdcReqFutureSignOutField) <> 236}{$MESSAGE Error 'struct TThostFtdcReqFutureSignOutField size mismatch: expect 236'}{$IFEND}

  PThostFtdcRspFutureSignOutField = ^TThostFtdcRspFutureSignOutField;
  TThostFtdcRspFutureSignOutField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    InstallID: TThostFtdcInstallIDType;
    UserID: TThostFtdcUserIDType;
    Digest: TThostFtdcDigestType;
    CurrencyID: TThostFtdcCurrencyIDType;
    DeviceID: TThostFtdcDeviceIDType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    OperNo: TThostFtdcOperNoType;
    RequestID: TThostFtdcRequestIDType;
    TID: TThostFtdcTIDType;
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
  end;
  {$IF SizeOf(TThostFtdcRspFutureSignOutField) <> 324}{$MESSAGE Error 'struct TThostFtdcRspFutureSignOutField size mismatch: expect 324'}{$IFEND}

  PThostFtdcReqQueryTradeResultBySerialField = ^TThostFtdcReqQueryTradeResultBySerialField;
  TThostFtdcReqQueryTradeResultBySerialField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    Reference: TThostFtdcSerialType;
    RefrenceIssureType: TThostFtdcInstitutionTypeType;
    RefrenceIssure: TThostFtdcOrganCodeType;
    CustomerName: TThostFtdcIndividualNameType;
    IdCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    CustType: TThostFtdcCustTypeType;
    BankAccount: TThostFtdcBankAccountType;
    BankPassWord: TThostFtdcPasswordType;
    AccountID: TThostFtdcAccountIDType;
    Password: TThostFtdcPasswordType;
    CurrencyID: TThostFtdcCurrencyIDType;
    TradeAmount: TThostFtdcTradeAmountType;
    Digest: TThostFtdcDigestType;
    LongCustomerName: TThostFtdcLongIndividualNameType;
  end;
  {$IF SizeOf(TThostFtdcReqQueryTradeResultBySerialField) <> 608}{$MESSAGE Error 'struct TThostFtdcReqQueryTradeResultBySerialField size mismatch: expect 608'}{$IFEND}

  PThostFtdcRspQueryTradeResultBySerialField = ^TThostFtdcRspQueryTradeResultBySerialField;
  TThostFtdcRspQueryTradeResultBySerialField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
    Reference: TThostFtdcSerialType;
    RefrenceIssureType: TThostFtdcInstitutionTypeType;
    RefrenceIssure: TThostFtdcOrganCodeType;
    OriginReturnCode: TThostFtdcReturnCodeType;
    OriginDescrInfoForReturnCode: TThostFtdcDescrInfoForReturnCodeType;
    BankAccount: TThostFtdcBankAccountType;
    BankPassWord: TThostFtdcPasswordType;
    AccountID: TThostFtdcAccountIDType;
    Password: TThostFtdcPasswordType;
    CurrencyID: TThostFtdcCurrencyIDType;
    TradeAmount: TThostFtdcTradeAmountType;
    Digest: TThostFtdcDigestType;
  end;
  {$IF SizeOf(TThostFtdcRspQueryTradeResultBySerialField) <> 568}{$MESSAGE Error 'struct TThostFtdcRspQueryTradeResultBySerialField size mismatch: expect 568'}{$IFEND}

  PThostFtdcReqDayEndFileReadyField = ^TThostFtdcReqDayEndFileReadyField;
  TThostFtdcReqDayEndFileReadyField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    FileBusinessCode: TThostFtdcFileBusinessCodeType;
    Digest: TThostFtdcDigestType;
  end;
  {$IF SizeOf(TThostFtdcReqDayEndFileReadyField) <> 152}{$MESSAGE Error 'struct TThostFtdcReqDayEndFileReadyField size mismatch: expect 152'}{$IFEND}

  PThostFtdcReturnResultField = ^TThostFtdcReturnResultField;
  TThostFtdcReturnResultField = record
    ReturnCode: TThostFtdcReturnCodeType;
    DescrInfoForReturnCode: TThostFtdcDescrInfoForReturnCodeType;
  end;
  {$IF SizeOf(TThostFtdcReturnResultField) <> 136}{$MESSAGE Error 'struct TThostFtdcReturnResultField size mismatch: expect 136'}{$IFEND}

  PThostFtdcVerifyFuturePasswordField = ^TThostFtdcVerifyFuturePasswordField;
  TThostFtdcVerifyFuturePasswordField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    AccountID: TThostFtdcAccountIDType;
    Password: TThostFtdcPasswordType;
    BankAccount: TThostFtdcBankAccountType;
    BankPassWord: TThostFtdcPasswordType;
    InstallID: TThostFtdcInstallIDType;
    TID: TThostFtdcTIDType;
    CurrencyID: TThostFtdcCurrencyIDType;
  end;
  {$IF SizeOf(TThostFtdcVerifyFuturePasswordField) <> 260}{$MESSAGE Error 'struct TThostFtdcVerifyFuturePasswordField size mismatch: expect 260'}{$IFEND}

  PThostFtdcVerifyCustInfoField = ^TThostFtdcVerifyCustInfoField;
  TThostFtdcVerifyCustInfoField = record
    CustomerName: TThostFtdcIndividualNameType;
    IdCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    CustType: TThostFtdcCustTypeType;
    LongCustomerName: TThostFtdcLongIndividualNameType;
  end;
  {$IF SizeOf(TThostFtdcVerifyCustInfoField) <> 265}{$MESSAGE Error 'struct TThostFtdcVerifyCustInfoField size mismatch: expect 265'}{$IFEND}

  PThostFtdcVerifyFuturePasswordAndCustInfoField = ^TThostFtdcVerifyFuturePasswordAndCustInfoField;
  TThostFtdcVerifyFuturePasswordAndCustInfoField = record
    CustomerName: TThostFtdcIndividualNameType;
    IdCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    CustType: TThostFtdcCustTypeType;
    AccountID: TThostFtdcAccountIDType;
    Password: TThostFtdcPasswordType;
    CurrencyID: TThostFtdcCurrencyIDType;
    LongCustomerName: TThostFtdcLongIndividualNameType;
  end;
  {$IF SizeOf(TThostFtdcVerifyFuturePasswordAndCustInfoField) <> 323}{$MESSAGE Error 'struct TThostFtdcVerifyFuturePasswordAndCustInfoField size mismatch: expect 323'}{$IFEND}

  PThostFtdcDepositResultInformField = ^TThostFtdcDepositResultInformField;
  TThostFtdcDepositResultInformField = record
    DepositSeqNo: TThostFtdcDepositSeqNoType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    Deposit: TThostFtdcMoneyType;
    RequestID: TThostFtdcRequestIDType;
    ReturnCode: TThostFtdcReturnCodeType;
    DescrInfoForReturnCode: TThostFtdcDescrInfoForReturnCodeType;
  end;
  {$IF SizeOf(TThostFtdcDepositResultInformField) <> 192}{$MESSAGE Error 'struct TThostFtdcDepositResultInformField size mismatch: expect 192'}{$IFEND}

  PThostFtdcReqSyncKeyField = ^TThostFtdcReqSyncKeyField;
  TThostFtdcReqSyncKeyField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    InstallID: TThostFtdcInstallIDType;
    UserID: TThostFtdcUserIDType;
    Message: TThostFtdcAddInfoType;
    DeviceID: TThostFtdcDeviceIDType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    OperNo: TThostFtdcOperNoType;
    RequestID: TThostFtdcRequestIDType;
    TID: TThostFtdcTIDType;
  end;
  {$IF SizeOf(TThostFtdcReqSyncKeyField) <> 324}{$MESSAGE Error 'struct TThostFtdcReqSyncKeyField size mismatch: expect 324'}{$IFEND}

  PThostFtdcRspSyncKeyField = ^TThostFtdcRspSyncKeyField;
  TThostFtdcRspSyncKeyField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    InstallID: TThostFtdcInstallIDType;
    UserID: TThostFtdcUserIDType;
    Message: TThostFtdcAddInfoType;
    DeviceID: TThostFtdcDeviceIDType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    OperNo: TThostFtdcOperNoType;
    RequestID: TThostFtdcRequestIDType;
    TID: TThostFtdcTIDType;
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
  end;
  {$IF SizeOf(TThostFtdcRspSyncKeyField) <> 412}{$MESSAGE Error 'struct TThostFtdcRspSyncKeyField size mismatch: expect 412'}{$IFEND}

  PThostFtdcNotifyQueryAccountField = ^TThostFtdcNotifyQueryAccountField;
  TThostFtdcNotifyQueryAccountField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    CustomerName: TThostFtdcIndividualNameType;
    IdCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    CustType: TThostFtdcCustTypeType;
    BankAccount: TThostFtdcBankAccountType;
    BankPassWord: TThostFtdcPasswordType;
    AccountID: TThostFtdcAccountIDType;
    Password: TThostFtdcPasswordType;
    FutureSerial: TThostFtdcFutureSerialType;
    InstallID: TThostFtdcInstallIDType;
    UserID: TThostFtdcUserIDType;
    VerifyCertNoFlag: TThostFtdcYesNoIndicatorType;
    CurrencyID: TThostFtdcCurrencyIDType;
    Digest: TThostFtdcDigestType;
    BankAccType: TThostFtdcBankAccTypeType;
    DeviceID: TThostFtdcDeviceIDType;
    BankSecuAccType: TThostFtdcBankAccTypeType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    BankSecuAcc: TThostFtdcBankAccountType;
    BankPwdFlag: TThostFtdcPwdFlagType;
    SecuPwdFlag: TThostFtdcPwdFlagType;
    OperNo: TThostFtdcOperNoType;
    RequestID: TThostFtdcRequestIDType;
    TID: TThostFtdcTIDType;
    BankUseAmount: TThostFtdcTradeAmountType;
    BankFetchAmount: TThostFtdcTradeAmountType;
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
    LongCustomerName: TThostFtdcLongIndividualNameType;
  end;
  {$IF SizeOf(TThostFtdcNotifyQueryAccountField) <> 792}{$MESSAGE Error 'struct TThostFtdcNotifyQueryAccountField size mismatch: expect 792'}{$IFEND}

  PThostFtdcTransferSerialField = ^TThostFtdcTransferSerialField;
  TThostFtdcTransferSerialField = record
    PlateSerial: TThostFtdcPlateSerialType;
    TradeDate: TThostFtdcTradeDateType;
    TradingDay: TThostFtdcDateType;
    TradeTime: TThostFtdcTradeTimeType;
    TradeCode: TThostFtdcTradeCodeType;
    SessionID: TThostFtdcSessionIDType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BankAccType: TThostFtdcBankAccTypeType;
    BankAccount: TThostFtdcBankAccountType;
    BankSerial: TThostFtdcBankSerialType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    FutureAccType: TThostFtdcFutureAccTypeType;
    AccountID: TThostFtdcAccountIDType;
    InvestorID: TThostFtdcInvestorIDType;
    FutureSerial: TThostFtdcFutureSerialType;
    IdCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    CurrencyID: TThostFtdcCurrencyIDType;
    TradeAmount: TThostFtdcTradeAmountType;
    CustFee: TThostFtdcCustFeeType;
    BrokerFee: TThostFtdcFutureFeeType;
    AvailabilityFlag: TThostFtdcAvailabilityFlagType;
    OperatorCode: TThostFtdcOperatorCodeType;
    BankNewAccount: TThostFtdcBankAccountType;
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
  end;
  {$IF SizeOf(TThostFtdcTransferSerialField) <> 416}{$MESSAGE Error 'struct TThostFtdcTransferSerialField size mismatch: expect 416'}{$IFEND}

  PThostFtdcQryTransferSerialField = ^TThostFtdcQryTransferSerialField;
  TThostFtdcQryTransferSerialField = record
    BrokerID: TThostFtdcBrokerIDType;
    AccountID: TThostFtdcAccountIDType;
    BankID: TThostFtdcBankIDType;
    CurrencyID: TThostFtdcCurrencyIDType;
  end;
  {$IF SizeOf(TThostFtdcQryTransferSerialField) <> 32}{$MESSAGE Error 'struct TThostFtdcQryTransferSerialField size mismatch: expect 32'}{$IFEND}

  PThostFtdcNotifyFutureSignInField = ^TThostFtdcNotifyFutureSignInField;
  TThostFtdcNotifyFutureSignInField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    InstallID: TThostFtdcInstallIDType;
    UserID: TThostFtdcUserIDType;
    Digest: TThostFtdcDigestType;
    CurrencyID: TThostFtdcCurrencyIDType;
    DeviceID: TThostFtdcDeviceIDType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    OperNo: TThostFtdcOperNoType;
    RequestID: TThostFtdcRequestIDType;
    TID: TThostFtdcTIDType;
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
    PinKey: TThostFtdcPasswordKeyType;
    MacKey: TThostFtdcPasswordKeyType;
  end;
  {$IF SizeOf(TThostFtdcNotifyFutureSignInField) <> 580}{$MESSAGE Error 'struct TThostFtdcNotifyFutureSignInField size mismatch: expect 580'}{$IFEND}

  PThostFtdcNotifyFutureSignOutField = ^TThostFtdcNotifyFutureSignOutField;
  TThostFtdcNotifyFutureSignOutField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    InstallID: TThostFtdcInstallIDType;
    UserID: TThostFtdcUserIDType;
    Digest: TThostFtdcDigestType;
    CurrencyID: TThostFtdcCurrencyIDType;
    DeviceID: TThostFtdcDeviceIDType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    OperNo: TThostFtdcOperNoType;
    RequestID: TThostFtdcRequestIDType;
    TID: TThostFtdcTIDType;
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
  end;
  {$IF SizeOf(TThostFtdcNotifyFutureSignOutField) <> 324}{$MESSAGE Error 'struct TThostFtdcNotifyFutureSignOutField size mismatch: expect 324'}{$IFEND}

  PThostFtdcNotifySyncKeyField = ^TThostFtdcNotifySyncKeyField;
  TThostFtdcNotifySyncKeyField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    InstallID: TThostFtdcInstallIDType;
    UserID: TThostFtdcUserIDType;
    Message: TThostFtdcAddInfoType;
    DeviceID: TThostFtdcDeviceIDType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    OperNo: TThostFtdcOperNoType;
    RequestID: TThostFtdcRequestIDType;
    TID: TThostFtdcTIDType;
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
  end;
  {$IF SizeOf(TThostFtdcNotifySyncKeyField) <> 412}{$MESSAGE Error 'struct TThostFtdcNotifySyncKeyField size mismatch: expect 412'}{$IFEND}

  PThostFtdcQryAccountregisterField = ^TThostFtdcQryAccountregisterField;
  TThostFtdcQryAccountregisterField = record
    BrokerID: TThostFtdcBrokerIDType;
    AccountID: TThostFtdcAccountIDType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    CurrencyID: TThostFtdcCurrencyIDType;
  end;
  {$IF SizeOf(TThostFtdcQryAccountregisterField) <> 37}{$MESSAGE Error 'struct TThostFtdcQryAccountregisterField size mismatch: expect 37'}{$IFEND}

  PThostFtdcAccountregisterField = ^TThostFtdcAccountregisterField;
  TThostFtdcAccountregisterField = record
    TradeDay: TThostFtdcTradeDateType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BankAccount: TThostFtdcBankAccountType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    AccountID: TThostFtdcAccountIDType;
    IdCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    CustomerName: TThostFtdcIndividualNameType;
    CurrencyID: TThostFtdcCurrencyIDType;
    OpenOrDestroy: TThostFtdcOpenOrDestroyType;
    RegDate: TThostFtdcTradeDateType;
    OutDate: TThostFtdcTradeDateType;
    TID: TThostFtdcTIDType;
    CustType: TThostFtdcCustTypeType;
    BankAccType: TThostFtdcBankAccTypeType;
    LongCustomerName: TThostFtdcLongIndividualNameType;
  end;
  {$IF SizeOf(TThostFtdcAccountregisterField) <> 408}{$MESSAGE Error 'struct TThostFtdcAccountregisterField size mismatch: expect 408'}{$IFEND}

  PThostFtdcOpenAccountField = ^TThostFtdcOpenAccountField;
  TThostFtdcOpenAccountField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    CustomerName: TThostFtdcIndividualNameType;
    IdCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    Gender: TThostFtdcGenderType;
    CountryCode: TThostFtdcCountryCodeType;
    CustType: TThostFtdcCustTypeType;
    Address: TThostFtdcAddressType;
    ZipCode: TThostFtdcZipCodeType;
    Telephone: TThostFtdcTelephoneType;
    MobilePhone: TThostFtdcMobilePhoneType;
    Fax: TThostFtdcFaxType;
    EMail: TThostFtdcEMailType;
    MoneyAccountStatus: TThostFtdcMoneyAccountStatusType;
    BankAccount: TThostFtdcBankAccountType;
    BankPassWord: TThostFtdcPasswordType;
    AccountID: TThostFtdcAccountIDType;
    Password: TThostFtdcPasswordType;
    InstallID: TThostFtdcInstallIDType;
    VerifyCertNoFlag: TThostFtdcYesNoIndicatorType;
    CurrencyID: TThostFtdcCurrencyIDType;
    CashExchangeCode: TThostFtdcCashExchangeCodeType;
    Digest: TThostFtdcDigestType;
    BankAccType: TThostFtdcBankAccTypeType;
    DeviceID: TThostFtdcDeviceIDType;
    BankSecuAccType: TThostFtdcBankAccTypeType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    BankSecuAcc: TThostFtdcBankAccountType;
    BankPwdFlag: TThostFtdcPwdFlagType;
    SecuPwdFlag: TThostFtdcPwdFlagType;
    OperNo: TThostFtdcOperNoType;
    TID: TThostFtdcTIDType;
    UserID: TThostFtdcUserIDType;
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
    LongCustomerName: TThostFtdcLongIndividualNameType;
  end;
  {$IF SizeOf(TThostFtdcOpenAccountField) <> 1040}{$MESSAGE Error 'struct TThostFtdcOpenAccountField size mismatch: expect 1040'}{$IFEND}

  PThostFtdcCancelAccountField = ^TThostFtdcCancelAccountField;
  TThostFtdcCancelAccountField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    CustomerName: TThostFtdcIndividualNameType;
    IdCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    Gender: TThostFtdcGenderType;
    CountryCode: TThostFtdcCountryCodeType;
    CustType: TThostFtdcCustTypeType;
    Address: TThostFtdcAddressType;
    ZipCode: TThostFtdcZipCodeType;
    Telephone: TThostFtdcTelephoneType;
    MobilePhone: TThostFtdcMobilePhoneType;
    Fax: TThostFtdcFaxType;
    EMail: TThostFtdcEMailType;
    MoneyAccountStatus: TThostFtdcMoneyAccountStatusType;
    BankAccount: TThostFtdcBankAccountType;
    BankPassWord: TThostFtdcPasswordType;
    AccountID: TThostFtdcAccountIDType;
    Password: TThostFtdcPasswordType;
    InstallID: TThostFtdcInstallIDType;
    VerifyCertNoFlag: TThostFtdcYesNoIndicatorType;
    CurrencyID: TThostFtdcCurrencyIDType;
    CashExchangeCode: TThostFtdcCashExchangeCodeType;
    Digest: TThostFtdcDigestType;
    BankAccType: TThostFtdcBankAccTypeType;
    DeviceID: TThostFtdcDeviceIDType;
    BankSecuAccType: TThostFtdcBankAccTypeType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    BankSecuAcc: TThostFtdcBankAccountType;
    BankPwdFlag: TThostFtdcPwdFlagType;
    SecuPwdFlag: TThostFtdcPwdFlagType;
    OperNo: TThostFtdcOperNoType;
    TID: TThostFtdcTIDType;
    UserID: TThostFtdcUserIDType;
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
    LongCustomerName: TThostFtdcLongIndividualNameType;
  end;
  {$IF SizeOf(TThostFtdcCancelAccountField) <> 1040}{$MESSAGE Error 'struct TThostFtdcCancelAccountField size mismatch: expect 1040'}{$IFEND}

  PThostFtdcChangeAccountField = ^TThostFtdcChangeAccountField;
  TThostFtdcChangeAccountField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    CustomerName: TThostFtdcIndividualNameType;
    IdCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    Gender: TThostFtdcGenderType;
    CountryCode: TThostFtdcCountryCodeType;
    CustType: TThostFtdcCustTypeType;
    Address: TThostFtdcAddressType;
    ZipCode: TThostFtdcZipCodeType;
    Telephone: TThostFtdcTelephoneType;
    MobilePhone: TThostFtdcMobilePhoneType;
    Fax: TThostFtdcFaxType;
    EMail: TThostFtdcEMailType;
    MoneyAccountStatus: TThostFtdcMoneyAccountStatusType;
    BankAccount: TThostFtdcBankAccountType;
    BankPassWord: TThostFtdcPasswordType;
    NewBankAccount: TThostFtdcBankAccountType;
    NewBankPassWord: TThostFtdcPasswordType;
    AccountID: TThostFtdcAccountIDType;
    Password: TThostFtdcPasswordType;
    BankAccType: TThostFtdcBankAccTypeType;
    InstallID: TThostFtdcInstallIDType;
    VerifyCertNoFlag: TThostFtdcYesNoIndicatorType;
    CurrencyID: TThostFtdcCurrencyIDType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    BankPwdFlag: TThostFtdcPwdFlagType;
    SecuPwdFlag: TThostFtdcPwdFlagType;
    TID: TThostFtdcTIDType;
    Digest: TThostFtdcDigestType;
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
    LongCustomerName: TThostFtdcLongIndividualNameType;
  end;
  {$IF SizeOf(TThostFtdcChangeAccountField) <> 1044}{$MESSAGE Error 'struct TThostFtdcChangeAccountField size mismatch: expect 1044'}{$IFEND}

  PThostFtdcSecAgentACIDMapField = ^TThostFtdcSecAgentACIDMapField;
  TThostFtdcSecAgentACIDMapField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    AccountID: TThostFtdcAccountIDType;
    CurrencyID: TThostFtdcCurrencyIDType;
    BrokerSecAgentID: TThostFtdcAccountIDType;
  end;
  {$IF SizeOf(TThostFtdcSecAgentACIDMapField) <> 57}{$MESSAGE Error 'struct TThostFtdcSecAgentACIDMapField size mismatch: expect 57'}{$IFEND}

  PThostFtdcQrySecAgentACIDMapField = ^TThostFtdcQrySecAgentACIDMapField;
  TThostFtdcQrySecAgentACIDMapField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    AccountID: TThostFtdcAccountIDType;
    CurrencyID: TThostFtdcCurrencyIDType;
  end;
  {$IF SizeOf(TThostFtdcQrySecAgentACIDMapField) <> 44}{$MESSAGE Error 'struct TThostFtdcQrySecAgentACIDMapField size mismatch: expect 44'}{$IFEND}

  PThostFtdcUserRightsAssignField = ^TThostFtdcUserRightsAssignField;
  TThostFtdcUserRightsAssignField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    DRIdentityID: TThostFtdcDRIdentityIDType;
  end;
  {$IF SizeOf(TThostFtdcUserRightsAssignField) <> 32}{$MESSAGE Error 'struct TThostFtdcUserRightsAssignField size mismatch: expect 32'}{$IFEND}

  PThostFtdcBrokerUserRightAssignField = ^TThostFtdcBrokerUserRightAssignField;
  TThostFtdcBrokerUserRightAssignField = record
    BrokerID: TThostFtdcBrokerIDType;
    DRIdentityID: TThostFtdcDRIdentityIDType;
    Tradeable: TThostFtdcBoolType;
  end;
  {$IF SizeOf(TThostFtdcBrokerUserRightAssignField) <> 20}{$MESSAGE Error 'struct TThostFtdcBrokerUserRightAssignField size mismatch: expect 20'}{$IFEND}

  PThostFtdcDRTransferField = ^TThostFtdcDRTransferField;
  TThostFtdcDRTransferField = record
    OrigDRIdentityID: TThostFtdcDRIdentityIDType;
    DestDRIdentityID: TThostFtdcDRIdentityIDType;
    OrigBrokerID: TThostFtdcBrokerIDType;
    DestBrokerID: TThostFtdcBrokerIDType;
  end;
  {$IF SizeOf(TThostFtdcDRTransferField) <> 32}{$MESSAGE Error 'struct TThostFtdcDRTransferField size mismatch: expect 32'}{$IFEND}

  PThostFtdcFensUserInfoField = ^TThostFtdcFensUserInfoField;
  TThostFtdcFensUserInfoField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    LoginMode: TThostFtdcLoginModeType;
  end;
  {$IF SizeOf(TThostFtdcFensUserInfoField) <> 28}{$MESSAGE Error 'struct TThostFtdcFensUserInfoField size mismatch: expect 28'}{$IFEND}

  PThostFtdcCurrTransferIdentityField = ^TThostFtdcCurrTransferIdentityField;
  TThostFtdcCurrTransferIdentityField = record
    IdentityID: TThostFtdcDRIdentityIDType;
  end;
  {$IF SizeOf(TThostFtdcCurrTransferIdentityField) <> 4}{$MESSAGE Error 'struct TThostFtdcCurrTransferIdentityField size mismatch: expect 4'}{$IFEND}

  PThostFtdcLoginForbiddenUserField = ^TThostFtdcLoginForbiddenUserField;
  TThostFtdcLoginForbiddenUserField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    reserve1: TThostFtdcOldIPAddressType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcLoginForbiddenUserField) <> 76}{$MESSAGE Error 'struct TThostFtdcLoginForbiddenUserField size mismatch: expect 76'}{$IFEND}

  PThostFtdcQryLoginForbiddenUserField = ^TThostFtdcQryLoginForbiddenUserField;
  TThostFtdcQryLoginForbiddenUserField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
  end;
  {$IF SizeOf(TThostFtdcQryLoginForbiddenUserField) <> 27}{$MESSAGE Error 'struct TThostFtdcQryLoginForbiddenUserField size mismatch: expect 27'}{$IFEND}

  PThostFtdcTradingAccountReserveField = ^TThostFtdcTradingAccountReserveField;
  TThostFtdcTradingAccountReserveField = record
    BrokerID: TThostFtdcBrokerIDType;
    AccountID: TThostFtdcAccountIDType;
    Reserve: TThostFtdcMoneyType;
    CurrencyID: TThostFtdcCurrencyIDType;
  end;
  {$IF SizeOf(TThostFtdcTradingAccountReserveField) <> 40}{$MESSAGE Error 'struct TThostFtdcTradingAccountReserveField size mismatch: expect 40'}{$IFEND}

  PThostFtdcQryLoginForbiddenIPField = ^TThostFtdcQryLoginForbiddenIPField;
  TThostFtdcQryLoginForbiddenIPField = record
    reserve1: TThostFtdcOldIPAddressType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcQryLoginForbiddenIPField) <> 49}{$MESSAGE Error 'struct TThostFtdcQryLoginForbiddenIPField size mismatch: expect 49'}{$IFEND}

  PThostFtdcQryIPListField = ^TThostFtdcQryIPListField;
  TThostFtdcQryIPListField = record
    reserve1: TThostFtdcOldIPAddressType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcQryIPListField) <> 49}{$MESSAGE Error 'struct TThostFtdcQryIPListField size mismatch: expect 49'}{$IFEND}

  PThostFtdcQryUserRightsAssignField = ^TThostFtdcQryUserRightsAssignField;
  TThostFtdcQryUserRightsAssignField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
  end;
  {$IF SizeOf(TThostFtdcQryUserRightsAssignField) <> 27}{$MESSAGE Error 'struct TThostFtdcQryUserRightsAssignField size mismatch: expect 27'}{$IFEND}

  PThostFtdcReserveOpenAccountConfirmField = ^TThostFtdcReserveOpenAccountConfirmField;
  TThostFtdcReserveOpenAccountConfirmField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    CustomerName: TThostFtdcLongIndividualNameType;
    IdCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    Gender: TThostFtdcGenderType;
    CountryCode: TThostFtdcCountryCodeType;
    CustType: TThostFtdcCustTypeType;
    Address: TThostFtdcAddressType;
    ZipCode: TThostFtdcZipCodeType;
    Telephone: TThostFtdcTelephoneType;
    MobilePhone: TThostFtdcMobilePhoneType;
    Fax: TThostFtdcFaxType;
    EMail: TThostFtdcEMailType;
    MoneyAccountStatus: TThostFtdcMoneyAccountStatusType;
    BankAccount: TThostFtdcBankAccountType;
    BankPassWord: TThostFtdcPasswordType;
    InstallID: TThostFtdcInstallIDType;
    VerifyCertNoFlag: TThostFtdcYesNoIndicatorType;
    CurrencyID: TThostFtdcCurrencyIDType;
    Digest: TThostFtdcDigestType;
    BankAccType: TThostFtdcBankAccTypeType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    TID: TThostFtdcTIDType;
    AccountID: TThostFtdcAccountIDType;
    Password: TThostFtdcPasswordType;
    BankReserveOpenSeq: TThostFtdcBankSerialType;
    BookDate: TThostFtdcTradeDateType;
    BookPsw: TThostFtdcPasswordType;
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
  end;
  {$IF SizeOf(TThostFtdcReserveOpenAccountConfirmField) <> 976}{$MESSAGE Error 'struct TThostFtdcReserveOpenAccountConfirmField size mismatch: expect 976'}{$IFEND}

  PThostFtdcReserveOpenAccountField = ^TThostFtdcReserveOpenAccountField;
  TThostFtdcReserveOpenAccountField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    CustomerName: TThostFtdcLongIndividualNameType;
    IdCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    Gender: TThostFtdcGenderType;
    CountryCode: TThostFtdcCountryCodeType;
    CustType: TThostFtdcCustTypeType;
    Address: TThostFtdcAddressType;
    ZipCode: TThostFtdcZipCodeType;
    Telephone: TThostFtdcTelephoneType;
    MobilePhone: TThostFtdcMobilePhoneType;
    Fax: TThostFtdcFaxType;
    EMail: TThostFtdcEMailType;
    MoneyAccountStatus: TThostFtdcMoneyAccountStatusType;
    BankAccount: TThostFtdcBankAccountType;
    BankPassWord: TThostFtdcPasswordType;
    InstallID: TThostFtdcInstallIDType;
    VerifyCertNoFlag: TThostFtdcYesNoIndicatorType;
    CurrencyID: TThostFtdcCurrencyIDType;
    Digest: TThostFtdcDigestType;
    BankAccType: TThostFtdcBankAccTypeType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    TID: TThostFtdcTIDType;
    ReserveOpenAccStas: TThostFtdcReserveOpenAccStasType;
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
  end;
  {$IF SizeOf(TThostFtdcReserveOpenAccountField) <> 860}{$MESSAGE Error 'struct TThostFtdcReserveOpenAccountField size mismatch: expect 860'}{$IFEND}

  PThostFtdcAccountPropertyField = ^TThostFtdcAccountPropertyField;
  TThostFtdcAccountPropertyField = record
    BrokerID: TThostFtdcBrokerIDType;
    AccountID: TThostFtdcAccountIDType;
    BankID: TThostFtdcBankIDType;
    BankAccount: TThostFtdcBankAccountType;
    OpenName: TThostFtdcInvestorFullNameType;
    OpenBank: TThostFtdcOpenBankType;
    IsActive: TThostFtdcBoolType;
    AccountSourceType: TThostFtdcAccountSourceTypeType;
    OpenDate: TThostFtdcDateType;
    CancelDate: TThostFtdcDateType;
    OperatorID: TThostFtdcOperatorIDType;
    OperateDate: TThostFtdcDateType;
    OperateTime: TThostFtdcTimeType;
    CurrencyID: TThostFtdcCurrencyIDType;
  end;
  {$IF SizeOf(TThostFtdcAccountPropertyField) <> 384}{$MESSAGE Error 'struct TThostFtdcAccountPropertyField size mismatch: expect 384'}{$IFEND}

  PThostFtdcQryCurrDRIdentityField = ^TThostFtdcQryCurrDRIdentityField;
  TThostFtdcQryCurrDRIdentityField = record
    DRIdentityID: TThostFtdcDRIdentityIDType;
  end;
  {$IF SizeOf(TThostFtdcQryCurrDRIdentityField) <> 4}{$MESSAGE Error 'struct TThostFtdcQryCurrDRIdentityField size mismatch: expect 4'}{$IFEND}

  PThostFtdcCurrDRIdentityField = ^TThostFtdcCurrDRIdentityField;
  TThostFtdcCurrDRIdentityField = record
    DRIdentityID: TThostFtdcDRIdentityIDType;
  end;
  {$IF SizeOf(TThostFtdcCurrDRIdentityField) <> 4}{$MESSAGE Error 'struct TThostFtdcCurrDRIdentityField size mismatch: expect 4'}{$IFEND}

  PThostFtdcQrySecAgentCheckModeField = ^TThostFtdcQrySecAgentCheckModeField;
  TThostFtdcQrySecAgentCheckModeField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
  end;
  {$IF SizeOf(TThostFtdcQrySecAgentCheckModeField) <> 24}{$MESSAGE Error 'struct TThostFtdcQrySecAgentCheckModeField size mismatch: expect 24'}{$IFEND}

  PThostFtdcQrySecAgentTradeInfoField = ^TThostFtdcQrySecAgentTradeInfoField;
  TThostFtdcQrySecAgentTradeInfoField = record
    BrokerID: TThostFtdcBrokerIDType;
    BrokerSecAgentID: TThostFtdcAccountIDType;
  end;
  {$IF SizeOf(TThostFtdcQrySecAgentTradeInfoField) <> 24}{$MESSAGE Error 'struct TThostFtdcQrySecAgentTradeInfoField size mismatch: expect 24'}{$IFEND}

  PThostFtdcReqUserAuthMethodField = ^TThostFtdcReqUserAuthMethodField;
  TThostFtdcReqUserAuthMethodField = record
    TradingDay: TThostFtdcDateType;
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
  end;
  {$IF SizeOf(TThostFtdcReqUserAuthMethodField) <> 36}{$MESSAGE Error 'struct TThostFtdcReqUserAuthMethodField size mismatch: expect 36'}{$IFEND}

  PThostFtdcRspUserAuthMethodField = ^TThostFtdcRspUserAuthMethodField;
  TThostFtdcRspUserAuthMethodField = record
    UsableAuthMethod: TThostFtdcCurrentAuthMethodType;
  end;
  {$IF SizeOf(TThostFtdcRspUserAuthMethodField) <> 4}{$MESSAGE Error 'struct TThostFtdcRspUserAuthMethodField size mismatch: expect 4'}{$IFEND}

  PThostFtdcReqGenUserCaptchaField = ^TThostFtdcReqGenUserCaptchaField;
  TThostFtdcReqGenUserCaptchaField = record
    TradingDay: TThostFtdcDateType;
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
  end;
  {$IF SizeOf(TThostFtdcReqGenUserCaptchaField) <> 36}{$MESSAGE Error 'struct TThostFtdcReqGenUserCaptchaField size mismatch: expect 36'}{$IFEND}

  PThostFtdcRspGenUserCaptchaField = ^TThostFtdcRspGenUserCaptchaField;
  TThostFtdcRspGenUserCaptchaField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    CaptchaInfoLen: TThostFtdcCaptchaInfoLenType;
    CaptchaInfo: TThostFtdcCaptchaInfoType;
  end;
  {$IF SizeOf(TThostFtdcRspGenUserCaptchaField) <> 2596}{$MESSAGE Error 'struct TThostFtdcRspGenUserCaptchaField size mismatch: expect 2596'}{$IFEND}

  PThostFtdcReqGenUserTextField = ^TThostFtdcReqGenUserTextField;
  TThostFtdcReqGenUserTextField = record
    TradingDay: TThostFtdcDateType;
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
  end;
  {$IF SizeOf(TThostFtdcReqGenUserTextField) <> 36}{$MESSAGE Error 'struct TThostFtdcReqGenUserTextField size mismatch: expect 36'}{$IFEND}

  PThostFtdcRspGenUserTextField = ^TThostFtdcRspGenUserTextField;
  TThostFtdcRspGenUserTextField = record
    UserTextSeq: TThostFtdcUserTextSeqType;
  end;
  {$IF SizeOf(TThostFtdcRspGenUserTextField) <> 4}{$MESSAGE Error 'struct TThostFtdcRspGenUserTextField size mismatch: expect 4'}{$IFEND}

  PThostFtdcReqUserLoginWithCaptchaField = ^TThostFtdcReqUserLoginWithCaptchaField;
  TThostFtdcReqUserLoginWithCaptchaField = record
    TradingDay: TThostFtdcDateType;
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    Password: TThostFtdcPasswordType;
    UserProductInfo: TThostFtdcProductInfoType;
    InterfaceProductInfo: TThostFtdcProductInfoType;
    ProtocolInfo: TThostFtdcProtocolInfoType;
    MacAddress: TThostFtdcMacAddressType;
    reserve1: TThostFtdcOldIPAddressType;
    LoginRemark: TThostFtdcLoginRemarkType;
    Captcha: TThostFtdcPasswordType;
    ClientIPPort: TThostFtdcIPPortType;
    ClientIPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcReqUserLoginWithCaptchaField) <> 264}{$MESSAGE Error 'struct TThostFtdcReqUserLoginWithCaptchaField size mismatch: expect 264'}{$IFEND}

  PThostFtdcReqUserLoginWithTextField = ^TThostFtdcReqUserLoginWithTextField;
  TThostFtdcReqUserLoginWithTextField = record
    TradingDay: TThostFtdcDateType;
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    Password: TThostFtdcPasswordType;
    UserProductInfo: TThostFtdcProductInfoType;
    InterfaceProductInfo: TThostFtdcProductInfoType;
    ProtocolInfo: TThostFtdcProtocolInfoType;
    MacAddress: TThostFtdcMacAddressType;
    reserve1: TThostFtdcOldIPAddressType;
    LoginRemark: TThostFtdcLoginRemarkType;
    Text: TThostFtdcPasswordType;
    ClientIPPort: TThostFtdcIPPortType;
    ClientIPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcReqUserLoginWithTextField) <> 264}{$MESSAGE Error 'struct TThostFtdcReqUserLoginWithTextField size mismatch: expect 264'}{$IFEND}

  PThostFtdcReqUserLoginWithOTPField = ^TThostFtdcReqUserLoginWithOTPField;
  TThostFtdcReqUserLoginWithOTPField = record
    TradingDay: TThostFtdcDateType;
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    Password: TThostFtdcPasswordType;
    UserProductInfo: TThostFtdcProductInfoType;
    InterfaceProductInfo: TThostFtdcProductInfoType;
    ProtocolInfo: TThostFtdcProtocolInfoType;
    MacAddress: TThostFtdcMacAddressType;
    reserve1: TThostFtdcOldIPAddressType;
    LoginRemark: TThostFtdcLoginRemarkType;
    OTPPassword: TThostFtdcPasswordType;
    ClientIPPort: TThostFtdcIPPortType;
    ClientIPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcReqUserLoginWithOTPField) <> 264}{$MESSAGE Error 'struct TThostFtdcReqUserLoginWithOTPField size mismatch: expect 264'}{$IFEND}

  PThostFtdcReqApiHandshakeField = ^TThostFtdcReqApiHandshakeField;
  TThostFtdcReqApiHandshakeField = record
    CryptoKeyVersion: TThostFtdcCryptoKeyVersionType;
  end;
  {$IF SizeOf(TThostFtdcReqApiHandshakeField) <> 31}{$MESSAGE Error 'struct TThostFtdcReqApiHandshakeField size mismatch: expect 31'}{$IFEND}

  PThostFtdcRspApiHandshakeField = ^TThostFtdcRspApiHandshakeField;
  TThostFtdcRspApiHandshakeField = record
    FrontHandshakeDataLen: TThostFtdcHandshakeDataLenType;
    FrontHandshakeData: TThostFtdcHandshakeDataType;
    IsApiAuthEnabled: TThostFtdcBoolType;
  end;
  {$IF SizeOf(TThostFtdcRspApiHandshakeField) <> 312}{$MESSAGE Error 'struct TThostFtdcRspApiHandshakeField size mismatch: expect 312'}{$IFEND}

  PThostFtdcReqVerifyApiKeyField = ^TThostFtdcReqVerifyApiKeyField;
  TThostFtdcReqVerifyApiKeyField = record
    ApiHandshakeDataLen: TThostFtdcHandshakeDataLenType;
    ApiHandshakeData: TThostFtdcHandshakeDataType;
  end;
  {$IF SizeOf(TThostFtdcReqVerifyApiKeyField) <> 308}{$MESSAGE Error 'struct TThostFtdcReqVerifyApiKeyField size mismatch: expect 308'}{$IFEND}

  PThostFtdcDepartmentUserField = ^TThostFtdcDepartmentUserField;
  TThostFtdcDepartmentUserField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    InvestorRange: TThostFtdcDepartmentRangeType;
    InvestorID: TThostFtdcInvestorIDType;
  end;
  {$IF SizeOf(TThostFtdcDepartmentUserField) <> 41}{$MESSAGE Error 'struct TThostFtdcDepartmentUserField size mismatch: expect 41'}{$IFEND}

  PThostFtdcQueryFreqField = ^TThostFtdcQueryFreqField;
  TThostFtdcQueryFreqField = record
    QueryFreq: TThostFtdcQueryFreqType;
    FTDPkgFreq: TThostFtdcQueryFreqType;
  end;
  {$IF SizeOf(TThostFtdcQueryFreqField) <> 8}{$MESSAGE Error 'struct TThostFtdcQueryFreqField size mismatch: expect 8'}{$IFEND}

  PThostFtdcAuthForbiddenIPField = ^TThostFtdcAuthForbiddenIPField;
  TThostFtdcAuthForbiddenIPField = record
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcAuthForbiddenIPField) <> 33}{$MESSAGE Error 'struct TThostFtdcAuthForbiddenIPField size mismatch: expect 33'}{$IFEND}

  PThostFtdcQryAuthForbiddenIPField = ^TThostFtdcQryAuthForbiddenIPField;
  TThostFtdcQryAuthForbiddenIPField = record
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcQryAuthForbiddenIPField) <> 33}{$MESSAGE Error 'struct TThostFtdcQryAuthForbiddenIPField size mismatch: expect 33'}{$IFEND}

  PThostFtdcSyncDelaySwapFrozenField = ^TThostFtdcSyncDelaySwapFrozenField;
  TThostFtdcSyncDelaySwapFrozenField = record
    DelaySwapSeqNo: TThostFtdcDepositSeqNoType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    FromCurrencyID: TThostFtdcCurrencyIDType;
    FromRemainSwap: TThostFtdcMoneyType;
    IsManualSwap: TThostFtdcBoolType;
  end;
  {$IF SizeOf(TThostFtdcSyncDelaySwapFrozenField) <> 64}{$MESSAGE Error 'struct TThostFtdcSyncDelaySwapFrozenField size mismatch: expect 64'}{$IFEND}

  PThostFtdcUserSystemInfoField = ^TThostFtdcUserSystemInfoField;
  TThostFtdcUserSystemInfoField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    ClientSystemInfoLen: TThostFtdcSystemInfoLenType;
    ClientSystemInfo: TThostFtdcClientSystemInfoType;
    reserve1: TThostFtdcOldIPAddressType;
    ClientIPPort: TThostFtdcIPPortType;
    ClientLoginTime: TThostFtdcTimeType;
    ClientAppID: TThostFtdcAppIDType;
    ClientPublicIP: TThostFtdcIPAddressType;
    ClientLoginRemark: TThostFtdcClientLoginRemarkType;
    MAC: TThostFtdcDeviceTagType;
  end;
  {$IF SizeOf(TThostFtdcUserSystemInfoField) <> 596}{$MESSAGE Error 'struct TThostFtdcUserSystemInfoField size mismatch: expect 596'}{$IFEND}

  PThostFtdcAuthUserIDField = ^TThostFtdcAuthUserIDField;
  TThostFtdcAuthUserIDField = record
    BrokerID: TThostFtdcBrokerIDType;
    AppID: TThostFtdcAppIDType;
    UserID: TThostFtdcUserIDType;
    AuthType: TThostFtdcAuthTypeType;
  end;
  {$IF SizeOf(TThostFtdcAuthUserIDField) <> 61}{$MESSAGE Error 'struct TThostFtdcAuthUserIDField size mismatch: expect 61'}{$IFEND}

  PThostFtdcAuthIPField = ^TThostFtdcAuthIPField;
  TThostFtdcAuthIPField = record
    BrokerID: TThostFtdcBrokerIDType;
    AppID: TThostFtdcAppIDType;
    IPAddress: TThostFtdcIPAddressType;
  end;
  {$IF SizeOf(TThostFtdcAuthIPField) <> 77}{$MESSAGE Error 'struct TThostFtdcAuthIPField size mismatch: expect 77'}{$IFEND}

  PThostFtdcQryClassifiedInstrumentField = ^TThostFtdcQryClassifiedInstrumentField;
  TThostFtdcQryClassifiedInstrumentField = record
    InstrumentID: TThostFtdcInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
    ProductID: TThostFtdcInstrumentIDType;
    TradingType: TThostFtdcTradingTypeType;
    ClassType: TThostFtdcClassTypeType;
  end;
  {$IF SizeOf(TThostFtdcQryClassifiedInstrumentField) <> 254}{$MESSAGE Error 'struct TThostFtdcQryClassifiedInstrumentField size mismatch: expect 254'}{$IFEND}

  PThostFtdcQryCombPromotionParamField = ^TThostFtdcQryCombPromotionParamField;
  TThostFtdcQryCombPromotionParamField = record
    ExchangeID: TThostFtdcExchangeIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryCombPromotionParamField) <> 90}{$MESSAGE Error 'struct TThostFtdcQryCombPromotionParamField size mismatch: expect 90'}{$IFEND}

  PThostFtdcCombPromotionParamField = ^TThostFtdcCombPromotionParamField;
  TThostFtdcCombPromotionParamField = record
    ExchangeID: TThostFtdcExchangeIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    CombHedgeFlag: TThostFtdcCombHedgeFlagType;
    Xparameter: TThostFtdcDiscountRatioType;
  end;
  {$IF SizeOf(TThostFtdcCombPromotionParamField) <> 104}{$MESSAGE Error 'struct TThostFtdcCombPromotionParamField size mismatch: expect 104'}{$IFEND}

  PThostFtdcReqUserLoginSMField = ^TThostFtdcReqUserLoginSMField;
  TThostFtdcReqUserLoginSMField = record
    TradingDay: TThostFtdcDateType;
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    Password: TThostFtdcPasswordType;
    UserProductInfo: TThostFtdcProductInfoType;
    InterfaceProductInfo: TThostFtdcProductInfoType;
    ProtocolInfo: TThostFtdcProtocolInfoType;
    MacAddress: TThostFtdcMacAddressType;
    OneTimePassword: TThostFtdcPasswordType;
    reserve1: TThostFtdcOldIPAddressType;
    LoginRemark: TThostFtdcLoginRemarkType;
    ClientIPPort: TThostFtdcIPPortType;
    ClientIPAddress: TThostFtdcIPAddressType;
    SMSCode: TThostFtdcSMSCodeType;
    BrokerName: TThostFtdcBrokerNameType;
    AuthCode: TThostFtdcAuthCodeType;
    AppID: TThostFtdcAppIDType;
    PIN: TThostFtdcPasswordType;
  end;
  {$IF SizeOf(TThostFtdcReqUserLoginSMField) <> 452}{$MESSAGE Error 'struct TThostFtdcReqUserLoginSMField size mismatch: expect 452'}{$IFEND}

  PThostFtdcQryRiskSettleInvstPositionField = ^TThostFtdcQryRiskSettleInvstPositionField;
  TThostFtdcQryRiskSettleInvstPositionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryRiskSettleInvstPositionField) <> 105}{$MESSAGE Error 'struct TThostFtdcQryRiskSettleInvstPositionField size mismatch: expect 105'}{$IFEND}

  PThostFtdcQryRiskSettleProductStatusField = ^TThostFtdcQryRiskSettleProductStatusField;
  TThostFtdcQryRiskSettleProductStatusField = record
    ProductID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryRiskSettleProductStatusField) <> 81}{$MESSAGE Error 'struct TThostFtdcQryRiskSettleProductStatusField size mismatch: expect 81'}{$IFEND}

  PThostFtdcRiskSettleInvstPositionField = ^TThostFtdcRiskSettleInvstPositionField;
  TThostFtdcRiskSettleInvstPositionField = record
    InstrumentID: TThostFtdcInstrumentIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    PosiDirection: TThostFtdcPosiDirectionType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    PositionDate: TThostFtdcPositionDateType;
    YdPosition: TThostFtdcVolumeType;
    Position: TThostFtdcVolumeType;
    LongFrozen: TThostFtdcVolumeType;
    ShortFrozen: TThostFtdcVolumeType;
    LongFrozenAmount: TThostFtdcMoneyType;
    ShortFrozenAmount: TThostFtdcMoneyType;
    OpenVolume: TThostFtdcVolumeType;
    CloseVolume: TThostFtdcVolumeType;
    OpenAmount: TThostFtdcMoneyType;
    CloseAmount: TThostFtdcMoneyType;
    PositionCost: TThostFtdcMoneyType;
    PreMargin: TThostFtdcMoneyType;
    UseMargin: TThostFtdcMoneyType;
    FrozenMargin: TThostFtdcMoneyType;
    FrozenCash: TThostFtdcMoneyType;
    FrozenCommission: TThostFtdcMoneyType;
    CashIn: TThostFtdcMoneyType;
    Commission: TThostFtdcMoneyType;
    CloseProfit: TThostFtdcMoneyType;
    PositionProfit: TThostFtdcMoneyType;
    PreSettlementPrice: TThostFtdcPriceType;
    SettlementPrice: TThostFtdcPriceType;
    TradingDay: TThostFtdcDateType;
    SettlementID: TThostFtdcSettlementIDType;
    OpenCost: TThostFtdcMoneyType;
    ExchangeMargin: TThostFtdcMoneyType;
    CombPosition: TThostFtdcVolumeType;
    CombLongFrozen: TThostFtdcVolumeType;
    CombShortFrozen: TThostFtdcVolumeType;
    CloseProfitByDate: TThostFtdcMoneyType;
    CloseProfitByTrade: TThostFtdcMoneyType;
    TodayPosition: TThostFtdcVolumeType;
    MarginRateByMoney: TThostFtdcRatioType;
    MarginRateByVolume: TThostFtdcRatioType;
    StrikeFrozen: TThostFtdcVolumeType;
    StrikeFrozenAmount: TThostFtdcMoneyType;
    AbandonFrozen: TThostFtdcVolumeType;
    ExchangeID: TThostFtdcExchangeIDType;
    YdStrikeFrozen: TThostFtdcVolumeType;
    InvestUnitID: TThostFtdcInvestUnitIDType;
    PositionCostOffset: TThostFtdcMoneyType;
    TasPosition: TThostFtdcVolumeType;
    TasPositionCost: TThostFtdcMoneyType;
  end;
  {$IF SizeOf(TThostFtdcRiskSettleInvstPositionField) <> 432}{$MESSAGE Error 'struct TThostFtdcRiskSettleInvstPositionField size mismatch: expect 432'}{$IFEND}

  PThostFtdcRiskSettleProductStatusField = ^TThostFtdcRiskSettleProductStatusField;
  TThostFtdcRiskSettleProductStatusField = record
    ExchangeID: TThostFtdcExchangeIDType;
    ProductID: TThostFtdcInstrumentIDType;
    ProductStatus: TThostFtdcProductStatusType;
  end;
  {$IF SizeOf(TThostFtdcRiskSettleProductStatusField) <> 91}{$MESSAGE Error 'struct TThostFtdcRiskSettleProductStatusField size mismatch: expect 91'}{$IFEND}

  PThostFtdcSyncDeltaInfoField = ^TThostFtdcSyncDeltaInfoField;
  TThostFtdcSyncDeltaInfoField = record
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
    SyncDeltaStatus: TThostFtdcSyncDeltaStatusType;
    SyncDescription: TThostFtdcSyncDescriptionType;
    IsOnlyTrdDelta: TThostFtdcBoolType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaInfoField) <> 268}{$MESSAGE Error 'struct TThostFtdcSyncDeltaInfoField size mismatch: expect 268'}{$IFEND}

  PThostFtdcSyncDeltaProductStatusField = ^TThostFtdcSyncDeltaProductStatusField;
  TThostFtdcSyncDeltaProductStatusField = record
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
    ExchangeID: TThostFtdcExchangeIDType;
    ProductID: TThostFtdcInstrumentIDType;
    ProductStatus: TThostFtdcProductStatusType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaProductStatusField) <> 96}{$MESSAGE Error 'struct TThostFtdcSyncDeltaProductStatusField size mismatch: expect 96'}{$IFEND}

  PThostFtdcSyncDeltaInvstPosDtlField = ^TThostFtdcSyncDeltaInvstPosDtlField;
  TThostFtdcSyncDeltaInvstPosDtlField = record
    InstrumentID: TThostFtdcInstrumentIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    Direction: TThostFtdcDirectionType;
    OpenDate: TThostFtdcDateType;
    TradeID: TThostFtdcTradeIDType;
    Volume: TThostFtdcVolumeType;
    OpenPrice: TThostFtdcPriceType;
    TradingDay: TThostFtdcDateType;
    SettlementID: TThostFtdcSettlementIDType;
    TradeType: TThostFtdcTradeTypeType;
    CombInstrumentID: TThostFtdcInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    CloseProfitByDate: TThostFtdcMoneyType;
    CloseProfitByTrade: TThostFtdcMoneyType;
    PositionProfitByDate: TThostFtdcMoneyType;
    PositionProfitByTrade: TThostFtdcMoneyType;
    Margin: TThostFtdcMoneyType;
    ExchMargin: TThostFtdcMoneyType;
    MarginRateByMoney: TThostFtdcRatioType;
    MarginRateByVolume: TThostFtdcRatioType;
    LastSettlementPrice: TThostFtdcPriceType;
    SettlementPrice: TThostFtdcPriceType;
    CloseVolume: TThostFtdcVolumeType;
    CloseAmount: TThostFtdcMoneyType;
    TimeFirstVolume: TThostFtdcVolumeType;
    SpecPosiType: TThostFtdcSpecPosiTypeType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaInvstPosDtlField) <> 376}{$MESSAGE Error 'struct TThostFtdcSyncDeltaInvstPosDtlField size mismatch: expect 376'}{$IFEND}

  PThostFtdcSyncDeltaInvstPosCombDtlField = ^TThostFtdcSyncDeltaInvstPosCombDtlField;
  TThostFtdcSyncDeltaInvstPosCombDtlField = record
    TradingDay: TThostFtdcDateType;
    OpenDate: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    SettlementID: TThostFtdcSettlementIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ComTradeID: TThostFtdcTradeIDType;
    TradeID: TThostFtdcTradeIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    Direction: TThostFtdcDirectionType;
    TotalAmt: TThostFtdcVolumeType;
    Margin: TThostFtdcMoneyType;
    ExchMargin: TThostFtdcMoneyType;
    MarginRateByMoney: TThostFtdcRatioType;
    MarginRateByVolume: TThostFtdcRatioType;
    LegID: TThostFtdcLegIDType;
    LegMultiple: TThostFtdcLegMultipleType;
    TradeGroupID: TThostFtdcTradeGroupIDType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaInvstPosCombDtlField) <> 248}{$MESSAGE Error 'struct TThostFtdcSyncDeltaInvstPosCombDtlField size mismatch: expect 248'}{$IFEND}

  PThostFtdcSyncDeltaTradingAccountField = ^TThostFtdcSyncDeltaTradingAccountField;
  TThostFtdcSyncDeltaTradingAccountField = record
    BrokerID: TThostFtdcBrokerIDType;
    AccountID: TThostFtdcAccountIDType;
    PreMortgage: TThostFtdcMoneyType;
    PreCredit: TThostFtdcMoneyType;
    PreDeposit: TThostFtdcMoneyType;
    PreBalance: TThostFtdcMoneyType;
    PreMargin: TThostFtdcMoneyType;
    InterestBase: TThostFtdcMoneyType;
    Interest: TThostFtdcMoneyType;
    Deposit: TThostFtdcMoneyType;
    Withdraw: TThostFtdcMoneyType;
    FrozenMargin: TThostFtdcMoneyType;
    FrozenCash: TThostFtdcMoneyType;
    FrozenCommission: TThostFtdcMoneyType;
    CurrMargin: TThostFtdcMoneyType;
    CashIn: TThostFtdcMoneyType;
    Commission: TThostFtdcMoneyType;
    CloseProfit: TThostFtdcMoneyType;
    PositionProfit: TThostFtdcMoneyType;
    Balance: TThostFtdcMoneyType;
    Available: TThostFtdcMoneyType;
    WithdrawQuota: TThostFtdcMoneyType;
    Reserve: TThostFtdcMoneyType;
    TradingDay: TThostFtdcDateType;
    SettlementID: TThostFtdcSettlementIDType;
    Credit: TThostFtdcMoneyType;
    Mortgage: TThostFtdcMoneyType;
    ExchangeMargin: TThostFtdcMoneyType;
    DeliveryMargin: TThostFtdcMoneyType;
    ExchangeDeliveryMargin: TThostFtdcMoneyType;
    ReserveBalance: TThostFtdcMoneyType;
    CurrencyID: TThostFtdcCurrencyIDType;
    PreFundMortgageIn: TThostFtdcMoneyType;
    PreFundMortgageOut: TThostFtdcMoneyType;
    FundMortgageIn: TThostFtdcMoneyType;
    FundMortgageOut: TThostFtdcMoneyType;
    FundMortgageAvailable: TThostFtdcMoneyType;
    MortgageableFund: TThostFtdcMoneyType;
    SpecProductMargin: TThostFtdcMoneyType;
    SpecProductFrozenMargin: TThostFtdcMoneyType;
    SpecProductCommission: TThostFtdcMoneyType;
    SpecProductFrozenCommission: TThostFtdcMoneyType;
    SpecProductPositionProfit: TThostFtdcMoneyType;
    SpecProductCloseProfit: TThostFtdcMoneyType;
    SpecProductPositionProfitByAlg: TThostFtdcMoneyType;
    SpecProductExchangeMargin: TThostFtdcMoneyType;
    FrozenSwap: TThostFtdcMoneyType;
    RemainSwap: TThostFtdcMoneyType;
    OptionValue: TThostFtdcMoneyType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaTradingAccountField) <> 408}{$MESSAGE Error 'struct TThostFtdcSyncDeltaTradingAccountField size mismatch: expect 408'}{$IFEND}

  PThostFtdcSyncDeltaInitInvstMarginField = ^TThostFtdcSyncDeltaInitInvstMarginField;
  TThostFtdcSyncDeltaInitInvstMarginField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    LastRiskTotalInvstMargin: TThostFtdcMoneyType;
    LastRiskTotalExchMargin: TThostFtdcMoneyType;
    ThisSyncInvstMargin: TThostFtdcMoneyType;
    ThisSyncExchMargin: TThostFtdcMoneyType;
    RemainRiskInvstMargin: TThostFtdcMoneyType;
    RemainRiskExchMargin: TThostFtdcMoneyType;
    LastRiskSpecTotalInvstMargin: TThostFtdcMoneyType;
    LastRiskSpecTotalExchMargin: TThostFtdcMoneyType;
    ThisSyncSpecInvstMargin: TThostFtdcMoneyType;
    ThisSyncSpecExchMargin: TThostFtdcMoneyType;
    RemainRiskSpecInvstMargin: TThostFtdcMoneyType;
    RemainRiskSpecExchMargin: TThostFtdcMoneyType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaInitInvstMarginField) <> 128}{$MESSAGE Error 'struct TThostFtdcSyncDeltaInitInvstMarginField size mismatch: expect 128'}{$IFEND}

  PThostFtdcSyncDeltaDceCombInstrumentField = ^TThostFtdcSyncDeltaDceCombInstrumentField;
  TThostFtdcSyncDeltaDceCombInstrumentField = record
    CombInstrumentID: TThostFtdcInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
    TradeGroupID: TThostFtdcTradeGroupIDType;
    CombHedgeFlag: TThostFtdcHedgeFlagType;
    CombinationType: TThostFtdcDceCombinationTypeType;
    Direction: TThostFtdcDirectionType;
    ProductID: TThostFtdcInstrumentIDType;
    Xparameter: TThostFtdcDiscountRatioType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaDceCombInstrumentField) <> 280}{$MESSAGE Error 'struct TThostFtdcSyncDeltaDceCombInstrumentField size mismatch: expect 280'}{$IFEND}

  PThostFtdcSyncDeltaInvstMarginRateField = ^TThostFtdcSyncDeltaInvstMarginRateField;
  TThostFtdcSyncDeltaInvstMarginRateField = record
    InstrumentID: TThostFtdcInstrumentIDType;
    InvestorRange: TThostFtdcInvestorRangeType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    LongMarginRatioByMoney: TThostFtdcRatioType;
    LongMarginRatioByVolume: TThostFtdcMoneyType;
    ShortMarginRatioByMoney: TThostFtdcRatioType;
    ShortMarginRatioByVolume: TThostFtdcMoneyType;
    IsRelative: TThostFtdcBoolType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaInvstMarginRateField) <> 160}{$MESSAGE Error 'struct TThostFtdcSyncDeltaInvstMarginRateField size mismatch: expect 160'}{$IFEND}

  PThostFtdcSyncDeltaExchMarginRateField = ^TThostFtdcSyncDeltaExchMarginRateField;
  TThostFtdcSyncDeltaExchMarginRateField = record
    BrokerID: TThostFtdcBrokerIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    LongMarginRatioByMoney: TThostFtdcRatioType;
    LongMarginRatioByVolume: TThostFtdcMoneyType;
    ShortMarginRatioByMoney: TThostFtdcRatioType;
    ShortMarginRatioByVolume: TThostFtdcMoneyType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaExchMarginRateField) <> 136}{$MESSAGE Error 'struct TThostFtdcSyncDeltaExchMarginRateField size mismatch: expect 136'}{$IFEND}

  PThostFtdcSyncDeltaOptExchMarginField = ^TThostFtdcSyncDeltaOptExchMarginField;
  TThostFtdcSyncDeltaOptExchMarginField = record
    BrokerID: TThostFtdcBrokerIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    SShortMarginRatioByMoney: TThostFtdcRatioType;
    SShortMarginRatioByVolume: TThostFtdcMoneyType;
    HShortMarginRatioByMoney: TThostFtdcRatioType;
    HShortMarginRatioByVolume: TThostFtdcMoneyType;
    AShortMarginRatioByMoney: TThostFtdcRatioType;
    AShortMarginRatioByVolume: TThostFtdcMoneyType;
    MShortMarginRatioByMoney: TThostFtdcRatioType;
    MShortMarginRatioByVolume: TThostFtdcMoneyType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaOptExchMarginField) <> 168}{$MESSAGE Error 'struct TThostFtdcSyncDeltaOptExchMarginField size mismatch: expect 168'}{$IFEND}

  PThostFtdcSyncDeltaOptInvstMarginField = ^TThostFtdcSyncDeltaOptInvstMarginField;
  TThostFtdcSyncDeltaOptInvstMarginField = record
    InstrumentID: TThostFtdcInstrumentIDType;
    InvestorRange: TThostFtdcInvestorRangeType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    SShortMarginRatioByMoney: TThostFtdcRatioType;
    SShortMarginRatioByVolume: TThostFtdcMoneyType;
    HShortMarginRatioByMoney: TThostFtdcRatioType;
    HShortMarginRatioByVolume: TThostFtdcMoneyType;
    AShortMarginRatioByMoney: TThostFtdcRatioType;
    AShortMarginRatioByVolume: TThostFtdcMoneyType;
    IsRelative: TThostFtdcBoolType;
    MShortMarginRatioByMoney: TThostFtdcRatioType;
    MShortMarginRatioByVolume: TThostFtdcMoneyType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaOptInvstMarginField) <> 192}{$MESSAGE Error 'struct TThostFtdcSyncDeltaOptInvstMarginField size mismatch: expect 192'}{$IFEND}

  PThostFtdcSyncDeltaInvstMarginRateULField = ^TThostFtdcSyncDeltaInvstMarginRateULField;
  TThostFtdcSyncDeltaInvstMarginRateULField = record
    InstrumentID: TThostFtdcInstrumentIDType;
    InvestorRange: TThostFtdcInvestorRangeType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    LongMarginRatioByMoney: TThostFtdcRatioType;
    LongMarginRatioByVolume: TThostFtdcMoneyType;
    ShortMarginRatioByMoney: TThostFtdcRatioType;
    ShortMarginRatioByVolume: TThostFtdcMoneyType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaInvstMarginRateULField) <> 152}{$MESSAGE Error 'struct TThostFtdcSyncDeltaInvstMarginRateULField size mismatch: expect 152'}{$IFEND}

  PThostFtdcSyncDeltaOptInvstCommRateField = ^TThostFtdcSyncDeltaOptInvstCommRateField;
  TThostFtdcSyncDeltaOptInvstCommRateField = record
    InstrumentID: TThostFtdcInstrumentIDType;
    InvestorRange: TThostFtdcInvestorRangeType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    OpenRatioByMoney: TThostFtdcRatioType;
    OpenRatioByVolume: TThostFtdcRatioType;
    CloseRatioByMoney: TThostFtdcRatioType;
    CloseRatioByVolume: TThostFtdcRatioType;
    CloseTodayRatioByMoney: TThostFtdcRatioType;
    CloseTodayRatioByVolume: TThostFtdcRatioType;
    StrikeRatioByMoney: TThostFtdcRatioType;
    StrikeRatioByVolume: TThostFtdcRatioType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaOptInvstCommRateField) <> 184}{$MESSAGE Error 'struct TThostFtdcSyncDeltaOptInvstCommRateField size mismatch: expect 184'}{$IFEND}

  PThostFtdcSyncDeltaInvstCommRateField = ^TThostFtdcSyncDeltaInvstCommRateField;
  TThostFtdcSyncDeltaInvstCommRateField = record
    InstrumentID: TThostFtdcInstrumentIDType;
    InvestorRange: TThostFtdcInvestorRangeType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    OpenRatioByMoney: TThostFtdcRatioType;
    OpenRatioByVolume: TThostFtdcRatioType;
    CloseRatioByMoney: TThostFtdcRatioType;
    CloseRatioByVolume: TThostFtdcRatioType;
    CloseTodayRatioByMoney: TThostFtdcRatioType;
    CloseTodayRatioByVolume: TThostFtdcRatioType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaInvstCommRateField) <> 168}{$MESSAGE Error 'struct TThostFtdcSyncDeltaInvstCommRateField size mismatch: expect 168'}{$IFEND}

  PThostFtdcSyncDeltaProductExchRateField = ^TThostFtdcSyncDeltaProductExchRateField;
  TThostFtdcSyncDeltaProductExchRateField = record
    ProductID: TThostFtdcInstrumentIDType;
    QuoteCurrencyID: TThostFtdcCurrencyIDType;
    ExchangeRate: TThostFtdcExchangeRateType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaProductExchRateField) <> 104}{$MESSAGE Error 'struct TThostFtdcSyncDeltaProductExchRateField size mismatch: expect 104'}{$IFEND}

  PThostFtdcSyncDeltaDepthMarketDataField = ^TThostFtdcSyncDeltaDepthMarketDataField;
  TThostFtdcSyncDeltaDepthMarketDataField = record
    TradingDay: TThostFtdcDateType;
    InstrumentID: TThostFtdcInstrumentIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
    LastPrice: TThostFtdcPriceType;
    PreSettlementPrice: TThostFtdcPriceType;
    PreClosePrice: TThostFtdcPriceType;
    PreOpenInterest: TThostFtdcLargeVolumeType;
    OpenPrice: TThostFtdcPriceType;
    HighestPrice: TThostFtdcPriceType;
    LowestPrice: TThostFtdcPriceType;
    Volume: TThostFtdcVolumeType;
    Turnover: TThostFtdcMoneyType;
    OpenInterest: TThostFtdcLargeVolumeType;
    ClosePrice: TThostFtdcPriceType;
    SettlementPrice: TThostFtdcPriceType;
    UpperLimitPrice: TThostFtdcPriceType;
    LowerLimitPrice: TThostFtdcPriceType;
    PreDelta: TThostFtdcRatioType;
    CurrDelta: TThostFtdcRatioType;
    UpdateTime: TThostFtdcTimeType;
    UpdateMillisec: TThostFtdcMillisecType;
    BidPrice1: TThostFtdcPriceType;
    BidVolume1: TThostFtdcVolumeType;
    AskPrice1: TThostFtdcPriceType;
    AskVolume1: TThostFtdcVolumeType;
    BidPrice2: TThostFtdcPriceType;
    BidVolume2: TThostFtdcVolumeType;
    AskPrice2: TThostFtdcPriceType;
    AskVolume2: TThostFtdcVolumeType;
    BidPrice3: TThostFtdcPriceType;
    BidVolume3: TThostFtdcVolumeType;
    AskPrice3: TThostFtdcPriceType;
    AskVolume3: TThostFtdcVolumeType;
    BidPrice4: TThostFtdcPriceType;
    BidVolume4: TThostFtdcVolumeType;
    AskPrice4: TThostFtdcPriceType;
    AskVolume4: TThostFtdcVolumeType;
    BidPrice5: TThostFtdcPriceType;
    BidVolume5: TThostFtdcVolumeType;
    AskPrice5: TThostFtdcPriceType;
    AskVolume5: TThostFtdcVolumeType;
    AveragePrice: TThostFtdcPriceType;
    ActionDay: TThostFtdcDateType;
    BandingUpperPrice: TThostFtdcPriceType;
    BandingLowerPrice: TThostFtdcPriceType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaDepthMarketDataField) <> 536}{$MESSAGE Error 'struct TThostFtdcSyncDeltaDepthMarketDataField size mismatch: expect 536'}{$IFEND}

  PThostFtdcSyncDeltaIndexPriceField = ^TThostFtdcSyncDeltaIndexPriceField;
  TThostFtdcSyncDeltaIndexPriceField = record
    BrokerID: TThostFtdcBrokerIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    ClosePrice: TThostFtdcPriceType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaIndexPriceField) <> 112}{$MESSAGE Error 'struct TThostFtdcSyncDeltaIndexPriceField size mismatch: expect 112'}{$IFEND}

  PThostFtdcSyncDeltaEWarrantOffsetField = ^TThostFtdcSyncDeltaEWarrantOffsetField;
  TThostFtdcSyncDeltaEWarrantOffsetField = record
    TradingDay: TThostFtdcTradeDateType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    Direction: TThostFtdcDirectionType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    Volume: TThostFtdcVolumeType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaEWarrantOffsetField) <> 140}{$MESSAGE Error 'struct TThostFtdcSyncDeltaEWarrantOffsetField size mismatch: expect 140'}{$IFEND}

  PThostFtdcSPBMFutureParameterField = ^TThostFtdcSPBMFutureParameterField;
  TThostFtdcSPBMFutureParameterField = record
    TradingDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    ProdFamilyCode: TThostFtdcInstrumentIDType;
    Cvf: TThostFtdcVolumeMultipleType;
    TimeRange: TThostFtdcTimeRangeType;
    MarginRate: TThostFtdcRatioType;
    LockRateX: TThostFtdcRatioType;
    AddOnRate: TThostFtdcRatioType;
    PreSettlementPrice: TThostFtdcPriceType;
    AddOnLockRateX2: TThostFtdcRatioType;
  end;
  {$IF SizeOf(TThostFtdcSPBMFutureParameterField) <> 232}{$MESSAGE Error 'struct TThostFtdcSPBMFutureParameterField size mismatch: expect 232'}{$IFEND}

  PThostFtdcSPBMOptionParameterField = ^TThostFtdcSPBMOptionParameterField;
  TThostFtdcSPBMOptionParameterField = record
    TradingDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    ProdFamilyCode: TThostFtdcInstrumentIDType;
    Cvf: TThostFtdcVolumeMultipleType;
    DownPrice: TThostFtdcPriceType;
    Delta: TThostFtdcDeltaType;
    SlimiDelta: TThostFtdcDeltaType;
    PreSettlementPrice: TThostFtdcPriceType;
  end;
  {$IF SizeOf(TThostFtdcSPBMOptionParameterField) <> 216}{$MESSAGE Error 'struct TThostFtdcSPBMOptionParameterField size mismatch: expect 216'}{$IFEND}

  PThostFtdcSPBMIntraParameterField = ^TThostFtdcSPBMIntraParameterField;
  TThostFtdcSPBMIntraParameterField = record
    TradingDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    ProdFamilyCode: TThostFtdcInstrumentIDType;
    IntraRateY: TThostFtdcRatioType;
    AddOnIntraRateY2: TThostFtdcRatioType;
  end;
  {$IF SizeOf(TThostFtdcSPBMIntraParameterField) <> 120}{$MESSAGE Error 'struct TThostFtdcSPBMIntraParameterField size mismatch: expect 120'}{$IFEND}

  PThostFtdcSPBMInterParameterField = ^TThostFtdcSPBMInterParameterField;
  TThostFtdcSPBMInterParameterField = record
    TradingDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    SpreadId: TThostFtdcSpreadIdType;
    InterRateZ: TThostFtdcRatioType;
    Leg1ProdFamilyCode: TThostFtdcInstrumentIDType;
    Leg2ProdFamilyCode: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcSPBMInterParameterField) <> 200}{$MESSAGE Error 'struct TThostFtdcSPBMInterParameterField size mismatch: expect 200'}{$IFEND}

  PThostFtdcSyncSPBMParameterEndField = ^TThostFtdcSyncSPBMParameterEndField;
  TThostFtdcSyncSPBMParameterEndField = record
    TradingDay: TThostFtdcDateType;
  end;
  {$IF SizeOf(TThostFtdcSyncSPBMParameterEndField) <> 9}{$MESSAGE Error 'struct TThostFtdcSyncSPBMParameterEndField size mismatch: expect 9'}{$IFEND}

  PThostFtdcQrySPBMFutureParameterField = ^TThostFtdcQrySPBMFutureParameterField;
  TThostFtdcQrySPBMFutureParameterField = record
    ExchangeID: TThostFtdcExchangeIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    ProdFamilyCode: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQrySPBMFutureParameterField) <> 171}{$MESSAGE Error 'struct TThostFtdcQrySPBMFutureParameterField size mismatch: expect 171'}{$IFEND}

  PThostFtdcQrySPBMOptionParameterField = ^TThostFtdcQrySPBMOptionParameterField;
  TThostFtdcQrySPBMOptionParameterField = record
    ExchangeID: TThostFtdcExchangeIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    ProdFamilyCode: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQrySPBMOptionParameterField) <> 171}{$MESSAGE Error 'struct TThostFtdcQrySPBMOptionParameterField size mismatch: expect 171'}{$IFEND}

  PThostFtdcQrySPBMIntraParameterField = ^TThostFtdcQrySPBMIntraParameterField;
  TThostFtdcQrySPBMIntraParameterField = record
    ExchangeID: TThostFtdcExchangeIDType;
    ProdFamilyCode: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQrySPBMIntraParameterField) <> 90}{$MESSAGE Error 'struct TThostFtdcQrySPBMIntraParameterField size mismatch: expect 90'}{$IFEND}

  PThostFtdcQrySPBMInterParameterField = ^TThostFtdcQrySPBMInterParameterField;
  TThostFtdcQrySPBMInterParameterField = record
    ExchangeID: TThostFtdcExchangeIDType;
    Leg1ProdFamilyCode: TThostFtdcInstrumentIDType;
    Leg2ProdFamilyCode: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQrySPBMInterParameterField) <> 171}{$MESSAGE Error 'struct TThostFtdcQrySPBMInterParameterField size mismatch: expect 171'}{$IFEND}

  PThostFtdcSPBMPortfDefinitionField = ^TThostFtdcSPBMPortfDefinitionField;
  TThostFtdcSPBMPortfDefinitionField = record
    ExchangeID: TThostFtdcExchangeIDType;
    PortfolioDefID: TThostFtdcPortfolioDefIDType;
    ProdFamilyCode: TThostFtdcInstrumentIDType;
    IsSPBM: TThostFtdcBoolType;
  end;
  {$IF SizeOf(TThostFtdcSPBMPortfDefinitionField) <> 104}{$MESSAGE Error 'struct TThostFtdcSPBMPortfDefinitionField size mismatch: expect 104'}{$IFEND}

  PThostFtdcSPBMInvestorPortfDefField = ^TThostFtdcSPBMInvestorPortfDefField;
  TThostFtdcSPBMInvestorPortfDefField = record
    ExchangeID: TThostFtdcExchangeIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    PortfolioDefID: TThostFtdcPortfolioDefIDType;
  end;
  {$IF SizeOf(TThostFtdcSPBMInvestorPortfDefField) <> 40}{$MESSAGE Error 'struct TThostFtdcSPBMInvestorPortfDefField size mismatch: expect 40'}{$IFEND}

  PThostFtdcInvestorPortfMarginRatioField = ^TThostFtdcInvestorPortfMarginRatioField;
  TThostFtdcInvestorPortfMarginRatioField = record
    InvestorRange: TThostFtdcInvestorRangeType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    MarginRatio: TThostFtdcRatioType;
    ProductGroupID: TThostFtdcProductIDType;
  end;
  {$IF SizeOf(TThostFtdcInvestorPortfMarginRatioField) <> 96}{$MESSAGE Error 'struct TThostFtdcInvestorPortfMarginRatioField size mismatch: expect 96'}{$IFEND}

  PThostFtdcQrySPBMPortfDefinitionField = ^TThostFtdcQrySPBMPortfDefinitionField;
  TThostFtdcQrySPBMPortfDefinitionField = record
    ExchangeID: TThostFtdcExchangeIDType;
    PortfolioDefID: TThostFtdcPortfolioDefIDType;
    ProdFamilyCode: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQrySPBMPortfDefinitionField) <> 100}{$MESSAGE Error 'struct TThostFtdcQrySPBMPortfDefinitionField size mismatch: expect 100'}{$IFEND}

  PThostFtdcQrySPBMInvestorPortfDefField = ^TThostFtdcQrySPBMInvestorPortfDefField;
  TThostFtdcQrySPBMInvestorPortfDefField = record
    ExchangeID: TThostFtdcExchangeIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
  end;
  {$IF SizeOf(TThostFtdcQrySPBMInvestorPortfDefField) <> 33}{$MESSAGE Error 'struct TThostFtdcQrySPBMInvestorPortfDefField size mismatch: expect 33'}{$IFEND}

  PThostFtdcQryInvestorPortfMarginRatioField = ^TThostFtdcQryInvestorPortfMarginRatioField;
  TThostFtdcQryInvestorPortfMarginRatioField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ProductGroupID: TThostFtdcProductIDType;
  end;
  {$IF SizeOf(TThostFtdcQryInvestorPortfMarginRatioField) <> 74}{$MESSAGE Error 'struct TThostFtdcQryInvestorPortfMarginRatioField size mismatch: expect 74'}{$IFEND}

  PThostFtdcInvestorProdSPBMDetailField = ^TThostFtdcInvestorProdSPBMDetailField;
  TThostFtdcInvestorProdSPBMDetailField = record
    ExchangeID: TThostFtdcExchangeIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ProdFamilyCode: TThostFtdcInstrumentIDType;
    IntraInstrMargin: TThostFtdcMoneyType;
    BCollectingMargin: TThostFtdcMoneyType;
    SCollectingMargin: TThostFtdcMoneyType;
    IntraProdMargin: TThostFtdcMoneyType;
    NetMargin: TThostFtdcMoneyType;
    InterProdMargin: TThostFtdcMoneyType;
    SingleMargin: TThostFtdcMoneyType;
    AddOnMargin: TThostFtdcMoneyType;
    DeliveryMargin: TThostFtdcMoneyType;
    CallOptionMinRisk: TThostFtdcMoneyType;
    PutOptionMinRisk: TThostFtdcMoneyType;
    OptionMinRisk: TThostFtdcMoneyType;
    OptionValueOffset: TThostFtdcMoneyType;
    OptionRoyalty: TThostFtdcMoneyType;
    RealOptionValueOffset: TThostFtdcMoneyType;
    Margin: TThostFtdcMoneyType;
    ExchMargin: TThostFtdcMoneyType;
  end;
  {$IF SizeOf(TThostFtdcInvestorProdSPBMDetailField) <> 256}{$MESSAGE Error 'struct TThostFtdcInvestorProdSPBMDetailField size mismatch: expect 256'}{$IFEND}

  PThostFtdcQryInvestorProdSPBMDetailField = ^TThostFtdcQryInvestorProdSPBMDetailField;
  TThostFtdcQryInvestorProdSPBMDetailField = record
    ExchangeID: TThostFtdcExchangeIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ProdFamilyCode: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryInvestorProdSPBMDetailField) <> 114}{$MESSAGE Error 'struct TThostFtdcQryInvestorProdSPBMDetailField size mismatch: expect 114'}{$IFEND}

  PThostFtdcPortfTradeParamSettingField = ^TThostFtdcPortfTradeParamSettingField;
  TThostFtdcPortfTradeParamSettingField = record
    ExchangeID: TThostFtdcExchangeIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    Portfolio: TThostFtdcPortfolioType;
    IsActionVerify: TThostFtdcBoolType;
    IsCloseVerify: TThostFtdcBoolType;
  end;
  {$IF SizeOf(TThostFtdcPortfTradeParamSettingField) <> 44}{$MESSAGE Error 'struct TThostFtdcPortfTradeParamSettingField size mismatch: expect 44'}{$IFEND}

  PThostFtdcInvestorTradingRightField = ^TThostFtdcInvestorTradingRightField;
  TThostFtdcInvestorTradingRightField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    InvstTradingRight: TThostFtdcInvstTradingRightType;
  end;
  {$IF SizeOf(TThostFtdcInvestorTradingRightField) <> 25}{$MESSAGE Error 'struct TThostFtdcInvestorTradingRightField size mismatch: expect 25'}{$IFEND}

  PThostFtdcMortgageParamField = ^TThostFtdcMortgageParamField;
  TThostFtdcMortgageParamField = record
    BrokerID: TThostFtdcBrokerIDType;
    AccountID: TThostFtdcAccountIDType;
    MortgageBalance: TThostFtdcRatioType;
    CheckMortgageRatio: TThostFtdcBoolType;
  end;
  {$IF SizeOf(TThostFtdcMortgageParamField) <> 40}{$MESSAGE Error 'struct TThostFtdcMortgageParamField size mismatch: expect 40'}{$IFEND}

  PThostFtdcWithDrawParamField = ^TThostFtdcWithDrawParamField;
  TThostFtdcWithDrawParamField = record
    BrokerID: TThostFtdcBrokerIDType;
    AccountID: TThostFtdcAccountIDType;
    WithDrawParamID: TThostFtdcWithDrawParamIDType;
    WithDrawParamValue: TThostFtdcWithDrawParamValueType;
  end;
  {$IF SizeOf(TThostFtdcWithDrawParamField) <> 66}{$MESSAGE Error 'struct TThostFtdcWithDrawParamField size mismatch: expect 66'}{$IFEND}

  PThostFtdcThostUserFunctionField = ^TThostFtdcThostUserFunctionField;
  TThostFtdcThostUserFunctionField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    ThostFunctionCode: TThostFtdcThostFunctionCodeType;
  end;
  {$IF SizeOf(TThostFtdcThostUserFunctionField) <> 32}{$MESSAGE Error 'struct TThostFtdcThostUserFunctionField size mismatch: expect 32'}{$IFEND}

  PThostFtdcQryThostUserFunctionField = ^TThostFtdcQryThostUserFunctionField;
  TThostFtdcQryThostUserFunctionField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
  end;
  {$IF SizeOf(TThostFtdcQryThostUserFunctionField) <> 27}{$MESSAGE Error 'struct TThostFtdcQryThostUserFunctionField size mismatch: expect 27'}{$IFEND}

  PThostFtdcSPBMAddOnInterParameterField = ^TThostFtdcSPBMAddOnInterParameterField;
  TThostFtdcSPBMAddOnInterParameterField = record
    TradingDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    SpreadId: TThostFtdcSpreadIdType;
    AddOnInterRateZ2: TThostFtdcRatioType;
    Leg1ProdFamilyCode: TThostFtdcInstrumentIDType;
    Leg2ProdFamilyCode: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcSPBMAddOnInterParameterField) <> 200}{$MESSAGE Error 'struct TThostFtdcSPBMAddOnInterParameterField size mismatch: expect 200'}{$IFEND}

  PThostFtdcQrySPBMAddOnInterParameterField = ^TThostFtdcQrySPBMAddOnInterParameterField;
  TThostFtdcQrySPBMAddOnInterParameterField = record
    ExchangeID: TThostFtdcExchangeIDType;
    Leg1ProdFamilyCode: TThostFtdcInstrumentIDType;
    Leg2ProdFamilyCode: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQrySPBMAddOnInterParameterField) <> 171}{$MESSAGE Error 'struct TThostFtdcQrySPBMAddOnInterParameterField size mismatch: expect 171'}{$IFEND}

  PThostFtdcQryInvestorCommoditySPMMMarginField = ^TThostFtdcQryInvestorCommoditySPMMMarginField;
  TThostFtdcQryInvestorCommoditySPMMMarginField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    CommodityID: TThostFtdcSPMMProductIDType;
  end;
  {$IF SizeOf(TThostFtdcQryInvestorCommoditySPMMMarginField) <> 65}{$MESSAGE Error 'struct TThostFtdcQryInvestorCommoditySPMMMarginField size mismatch: expect 65'}{$IFEND}

  PThostFtdcQryInvestorCommodityGroupSPMMMarginField = ^TThostFtdcQryInvestorCommodityGroupSPMMMarginField;
  TThostFtdcQryInvestorCommodityGroupSPMMMarginField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    CommodityGroupID: TThostFtdcSPMMProductIDType;
  end;
  {$IF SizeOf(TThostFtdcQryInvestorCommodityGroupSPMMMarginField) <> 65}{$MESSAGE Error 'struct TThostFtdcQryInvestorCommodityGroupSPMMMarginField size mismatch: expect 65'}{$IFEND}

  PThostFtdcQrySPMMInstParamField = ^TThostFtdcQrySPMMInstParamField;
  TThostFtdcQrySPMMInstParamField = record
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQrySPMMInstParamField) <> 81}{$MESSAGE Error 'struct TThostFtdcQrySPMMInstParamField size mismatch: expect 81'}{$IFEND}

  PThostFtdcQrySPMMProductParamField = ^TThostFtdcQrySPMMProductParamField;
  TThostFtdcQrySPMMProductParamField = record
    ProductID: TThostFtdcSPMMProductIDType;
  end;
  {$IF SizeOf(TThostFtdcQrySPMMProductParamField) <> 41}{$MESSAGE Error 'struct TThostFtdcQrySPMMProductParamField size mismatch: expect 41'}{$IFEND}

  PThostFtdcInvestorCommoditySPMMMarginField = ^TThostFtdcInvestorCommoditySPMMMarginField;
  TThostFtdcInvestorCommoditySPMMMarginField = record
    ExchangeID: TThostFtdcExchangeIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    CommodityID: TThostFtdcSPMMProductIDType;
    MarginBeforeDiscount: TThostFtdcMoneyType;
    MarginNoDiscount: TThostFtdcMoneyType;
    LongPosRisk: TThostFtdcMoneyType;
    LongOpenFrozenRisk: TThostFtdcMoneyType;
    LongCloseFrozenRisk: TThostFtdcMoneyType;
    ShortPosRisk: TThostFtdcMoneyType;
    ShortOpenFrozenRisk: TThostFtdcMoneyType;
    ShortCloseFrozenRisk: TThostFtdcMoneyType;
    IntraCommodityRate: TThostFtdcSPMMDiscountRatioType;
    OptionDiscountRate: TThostFtdcSPMMDiscountRatioType;
    PosDiscount: TThostFtdcMoneyType;
    OpenFrozenDiscount: TThostFtdcMoneyType;
    NetRisk: TThostFtdcMoneyType;
    CloseFrozenMargin: TThostFtdcMoneyType;
    FrozenCommission: TThostFtdcMoneyType;
    Commission: TThostFtdcMoneyType;
    FrozenCash: TThostFtdcMoneyType;
    CashIn: TThostFtdcMoneyType;
    StrikeFrozenMargin: TThostFtdcMoneyType;
  end;
  {$IF SizeOf(TThostFtdcInvestorCommoditySPMMMarginField) <> 232}{$MESSAGE Error 'struct TThostFtdcInvestorCommoditySPMMMarginField size mismatch: expect 232'}{$IFEND}

  PThostFtdcInvestorCommodityGroupSPMMMarginField = ^TThostFtdcInvestorCommodityGroupSPMMMarginField;
  TThostFtdcInvestorCommodityGroupSPMMMarginField = record
    ExchangeID: TThostFtdcExchangeIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    CommodityGroupID: TThostFtdcSPMMProductIDType;
    MarginBeforeDiscount: TThostFtdcMoneyType;
    MarginNoDiscount: TThostFtdcMoneyType;
    LongRisk: TThostFtdcMoneyType;
    ShortRisk: TThostFtdcMoneyType;
    CloseFrozenMargin: TThostFtdcMoneyType;
    InterCommodityRate: TThostFtdcSPMMDiscountRatioType;
    MiniMarginRatio: TThostFtdcSPMMDiscountRatioType;
    AdjustRatio: TThostFtdcRatioType;
    IntraCommodityDiscount: TThostFtdcMoneyType;
    InterCommodityDiscount: TThostFtdcMoneyType;
    ExchMargin: TThostFtdcMoneyType;
    InvestorMargin: TThostFtdcMoneyType;
    FrozenCommission: TThostFtdcMoneyType;
    Commission: TThostFtdcMoneyType;
    FrozenCash: TThostFtdcMoneyType;
    CashIn: TThostFtdcMoneyType;
    StrikeFrozenMargin: TThostFtdcMoneyType;
  end;
  {$IF SizeOf(TThostFtdcInvestorCommodityGroupSPMMMarginField) <> 216}{$MESSAGE Error 'struct TThostFtdcInvestorCommodityGroupSPMMMarginField size mismatch: expect 216'}{$IFEND}

  PThostFtdcSPMMInstParamField = ^TThostFtdcSPMMInstParamField;
  TThostFtdcSPMMInstParamField = record
    ExchangeID: TThostFtdcExchangeIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    InstMarginCalID: TThostFtdcInstMarginCalIDType;
    CommodityID: TThostFtdcSPMMProductIDType;
    CommodityGroupID: TThostFtdcSPMMProductIDType;
  end;
  {$IF SizeOf(TThostFtdcSPMMInstParamField) <> 173}{$MESSAGE Error 'struct TThostFtdcSPMMInstParamField size mismatch: expect 173'}{$IFEND}

  PThostFtdcSPMMProductParamField = ^TThostFtdcSPMMProductParamField;
  TThostFtdcSPMMProductParamField = record
    ExchangeID: TThostFtdcExchangeIDType;
    ProductID: TThostFtdcSPMMProductIDType;
    CommodityID: TThostFtdcSPMMProductIDType;
    CommodityGroupID: TThostFtdcSPMMProductIDType;
  end;
  {$IF SizeOf(TThostFtdcSPMMProductParamField) <> 132}{$MESSAGE Error 'struct TThostFtdcSPMMProductParamField size mismatch: expect 132'}{$IFEND}

  PThostFtdcQryTraderAssignField = ^TThostFtdcQryTraderAssignField;
  TThostFtdcQryTraderAssignField = record
    TraderID: TThostFtdcTraderIDType;
  end;
  {$IF SizeOf(TThostFtdcQryTraderAssignField) <> 21}{$MESSAGE Error 'struct TThostFtdcQryTraderAssignField size mismatch: expect 21'}{$IFEND}

  PThostFtdcTraderAssignField = ^TThostFtdcTraderAssignField;
  TThostFtdcTraderAssignField = record
    BrokerID: TThostFtdcBrokerIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    TraderID: TThostFtdcTraderIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    DRIdentityID: TThostFtdcDRIdentityIDType;
  end;
  {$IF SizeOf(TThostFtdcTraderAssignField) <> 56}{$MESSAGE Error 'struct TThostFtdcTraderAssignField size mismatch: expect 56'}{$IFEND}

  PThostFtdcInvestorInfoCntSettingField = ^TThostFtdcInvestorInfoCntSettingField;
  TThostFtdcInvestorInfoCntSettingField = record
    ExchangeID: TThostFtdcExchangeIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ProductID: TThostFtdcProductIDType;
    IsCalInfoComm: TThostFtdcBoolType;
    IsLimitInfoMax: TThostFtdcBoolType;
    InfoMaxLimit: TThostFtdcVolumeType;
  end;
  {$IF SizeOf(TThostFtdcInvestorInfoCntSettingField) <> 88}{$MESSAGE Error 'struct TThostFtdcInvestorInfoCntSettingField size mismatch: expect 88'}{$IFEND}

  PThostFtdcRCAMSCombProductInfoField = ^TThostFtdcRCAMSCombProductInfoField;
  TThostFtdcRCAMSCombProductInfoField = record
    TradingDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    ProductID: TThostFtdcProductIDType;
    CombProductID: TThostFtdcProductIDType;
    ProductGroupID: TThostFtdcProductIDType;
  end;
  {$IF SizeOf(TThostFtdcRCAMSCombProductInfoField) <> 141}{$MESSAGE Error 'struct TThostFtdcRCAMSCombProductInfoField size mismatch: expect 141'}{$IFEND}

  PThostFtdcRCAMSInstrParameterField = ^TThostFtdcRCAMSInstrParameterField;
  TThostFtdcRCAMSInstrParameterField = record
    TradingDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    ProductID: TThostFtdcProductIDType;
    HedgeRate: TThostFtdcHedgeRateType;
  end;
  {$IF SizeOf(TThostFtdcRCAMSInstrParameterField) <> 72}{$MESSAGE Error 'struct TThostFtdcRCAMSInstrParameterField size mismatch: expect 72'}{$IFEND}

  PThostFtdcRCAMSIntraParameterField = ^TThostFtdcRCAMSIntraParameterField;
  TThostFtdcRCAMSIntraParameterField = record
    TradingDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    CombProductID: TThostFtdcProductIDType;
    HedgeRate: TThostFtdcHedgeRateType;
  end;
  {$IF SizeOf(TThostFtdcRCAMSIntraParameterField) <> 72}{$MESSAGE Error 'struct TThostFtdcRCAMSIntraParameterField size mismatch: expect 72'}{$IFEND}

  PThostFtdcRCAMSInterParameterField = ^TThostFtdcRCAMSInterParameterField;
  TThostFtdcRCAMSInterParameterField = record
    TradingDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    ProductGroupID: TThostFtdcProductIDType;
    Priority: TThostFtdcRCAMSPriorityType;
    CreditRate: TThostFtdcHedgeRateType;
    CombProduct1: TThostFtdcProductIDType;
    CombProduct2: TThostFtdcProductIDType;
  end;
  {$IF SizeOf(TThostFtdcRCAMSInterParameterField) <> 160}{$MESSAGE Error 'struct TThostFtdcRCAMSInterParameterField size mismatch: expect 160'}{$IFEND}

  PThostFtdcRCAMSShortOptAdjustParamField = ^TThostFtdcRCAMSShortOptAdjustParamField;
  TThostFtdcRCAMSShortOptAdjustParamField = record
    TradingDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    CombProductID: TThostFtdcProductIDType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    AdjustValue: TThostFtdcAdjustValueType;
  end;
  {$IF SizeOf(TThostFtdcRCAMSShortOptAdjustParamField) <> 72}{$MESSAGE Error 'struct TThostFtdcRCAMSShortOptAdjustParamField size mismatch: expect 72'}{$IFEND}

  PThostFtdcRCAMSInvestorCombPositionField = ^TThostFtdcRCAMSInvestorCombPositionField;
  TThostFtdcRCAMSInvestorCombPositionField = record
    ExchangeID: TThostFtdcExchangeIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    PosiDirection: TThostFtdcPosiDirectionType;
    CombInstrumentID: TThostFtdcInstrumentIDType;
    LegID: TThostFtdcLegIDType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
    TotalAmt: TThostFtdcVolumeType;
    ExchMargin: TThostFtdcMoneyType;
    Margin: TThostFtdcMoneyType;
  end;
  {$IF SizeOf(TThostFtdcRCAMSInvestorCombPositionField) <> 312}{$MESSAGE Error 'struct TThostFtdcRCAMSInvestorCombPositionField size mismatch: expect 312'}{$IFEND}

  PThostFtdcInvestorProdRCAMSMarginField = ^TThostFtdcInvestorProdRCAMSMarginField;
  TThostFtdcInvestorProdRCAMSMarginField = record
    ExchangeID: TThostFtdcExchangeIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    CombProductID: TThostFtdcProductIDType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    ProductGroupID: TThostFtdcProductIDType;
    RiskBeforeDiscount: TThostFtdcMoneyType;
    IntraInstrRisk: TThostFtdcMoneyType;
    BPosRisk: TThostFtdcMoneyType;
    SPosRisk: TThostFtdcMoneyType;
    IntraProdRisk: TThostFtdcMoneyType;
    NetRisk: TThostFtdcMoneyType;
    InterProdRisk: TThostFtdcMoneyType;
    ShortOptRiskAdj: TThostFtdcMoneyType;
    OptionRoyalty: TThostFtdcMoneyType;
    MMSACloseFrozenMargin: TThostFtdcMoneyType;
    CloseCombFrozenMargin: TThostFtdcMoneyType;
    CloseFrozenMargin: TThostFtdcMoneyType;
    MMSAOpenFrozenMargin: TThostFtdcMoneyType;
    DeliveryOpenFrozenMargin: TThostFtdcMoneyType;
    OpenFrozenMargin: TThostFtdcMoneyType;
    UseFrozenMargin: TThostFtdcMoneyType;
    MMSAExchMargin: TThostFtdcMoneyType;
    DeliveryExchMargin: TThostFtdcMoneyType;
    CombExchMargin: TThostFtdcMoneyType;
    ExchMargin: TThostFtdcMoneyType;
    UseMargin: TThostFtdcMoneyType;
  end;
  {$IF SizeOf(TThostFtdcInvestorProdRCAMSMarginField) <> 288}{$MESSAGE Error 'struct TThostFtdcInvestorProdRCAMSMarginField size mismatch: expect 288'}{$IFEND}

  PThostFtdcQryRCAMSCombProductInfoField = ^TThostFtdcQryRCAMSCombProductInfoField;
  TThostFtdcQryRCAMSCombProductInfoField = record
    ProductID: TThostFtdcProductIDType;
    CombProductID: TThostFtdcProductIDType;
    ProductGroupID: TThostFtdcProductIDType;
  end;
  {$IF SizeOf(TThostFtdcQryRCAMSCombProductInfoField) <> 123}{$MESSAGE Error 'struct TThostFtdcQryRCAMSCombProductInfoField size mismatch: expect 123'}{$IFEND}

  PThostFtdcQryRCAMSInstrParameterField = ^TThostFtdcQryRCAMSInstrParameterField;
  TThostFtdcQryRCAMSInstrParameterField = record
    ProductID: TThostFtdcProductIDType;
  end;
  {$IF SizeOf(TThostFtdcQryRCAMSInstrParameterField) <> 41}{$MESSAGE Error 'struct TThostFtdcQryRCAMSInstrParameterField size mismatch: expect 41'}{$IFEND}

  PThostFtdcQryRCAMSIntraParameterField = ^TThostFtdcQryRCAMSIntraParameterField;
  TThostFtdcQryRCAMSIntraParameterField = record
    CombProductID: TThostFtdcProductIDType;
  end;
  {$IF SizeOf(TThostFtdcQryRCAMSIntraParameterField) <> 41}{$MESSAGE Error 'struct TThostFtdcQryRCAMSIntraParameterField size mismatch: expect 41'}{$IFEND}

  PThostFtdcQryRCAMSInterParameterField = ^TThostFtdcQryRCAMSInterParameterField;
  TThostFtdcQryRCAMSInterParameterField = record
    ProductGroupID: TThostFtdcProductIDType;
    CombProduct1: TThostFtdcProductIDType;
    CombProduct2: TThostFtdcProductIDType;
  end;
  {$IF SizeOf(TThostFtdcQryRCAMSInterParameterField) <> 123}{$MESSAGE Error 'struct TThostFtdcQryRCAMSInterParameterField size mismatch: expect 123'}{$IFEND}

  PThostFtdcQryRCAMSShortOptAdjustParamField = ^TThostFtdcQryRCAMSShortOptAdjustParamField;
  TThostFtdcQryRCAMSShortOptAdjustParamField = record
    CombProductID: TThostFtdcProductIDType;
  end;
  {$IF SizeOf(TThostFtdcQryRCAMSShortOptAdjustParamField) <> 41}{$MESSAGE Error 'struct TThostFtdcQryRCAMSShortOptAdjustParamField size mismatch: expect 41'}{$IFEND}

  PThostFtdcQryRCAMSInvestorCombPositionField = ^TThostFtdcQryRCAMSInvestorCombPositionField;
  TThostFtdcQryRCAMSInvestorCombPositionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    CombInstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryRCAMSInvestorCombPositionField) <> 186}{$MESSAGE Error 'struct TThostFtdcQryRCAMSInvestorCombPositionField size mismatch: expect 186'}{$IFEND}

  PThostFtdcQryInvestorProdRCAMSMarginField = ^TThostFtdcQryInvestorProdRCAMSMarginField;
  TThostFtdcQryInvestorProdRCAMSMarginField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    CombProductID: TThostFtdcProductIDType;
    ProductGroupID: TThostFtdcProductIDType;
  end;
  {$IF SizeOf(TThostFtdcQryInvestorProdRCAMSMarginField) <> 106}{$MESSAGE Error 'struct TThostFtdcQryInvestorProdRCAMSMarginField size mismatch: expect 106'}{$IFEND}

  PThostFtdcRULEInstrParameterField = ^TThostFtdcRULEInstrParameterField;
  TThostFtdcRULEInstrParameterField = record
    TradingDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    InstrumentClass: TThostFtdcInstrumentClassType;
    StdInstrumentID: TThostFtdcInstrumentIDType;
    BSpecRatio: TThostFtdcRatioType;
    SSpecRatio: TThostFtdcRatioType;
    BHedgeRatio: TThostFtdcRatioType;
    SHedgeRatio: TThostFtdcRatioType;
    BAddOnMargin: TThostFtdcMoneyType;
    SAddOnMargin: TThostFtdcMoneyType;
    CommodityGroupID: TThostFtdcCommodityGroupIDType;
  end;
  {$IF SizeOf(TThostFtdcRULEInstrParameterField) <> 240}{$MESSAGE Error 'struct TThostFtdcRULEInstrParameterField size mismatch: expect 240'}{$IFEND}

  PThostFtdcRULEIntraParameterField = ^TThostFtdcRULEIntraParameterField;
  TThostFtdcRULEIntraParameterField = record
    TradingDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    ProdFamilyCode: TThostFtdcInstrumentIDType;
    StdInstrumentID: TThostFtdcInstrumentIDType;
    StdInstrMargin: TThostFtdcMoneyType;
    UsualIntraRate: TThostFtdcRatioType;
    DeliveryIntraRate: TThostFtdcRatioType;
  end;
  {$IF SizeOf(TThostFtdcRULEIntraParameterField) <> 208}{$MESSAGE Error 'struct TThostFtdcRULEIntraParameterField size mismatch: expect 208'}{$IFEND}

  PThostFtdcRULEInterParameterField = ^TThostFtdcRULEInterParameterField;
  TThostFtdcRULEInterParameterField = record
    TradingDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    SpreadId: TThostFtdcSpreadIdType;
    InterRate: TThostFtdcRatioType;
    Leg1ProdFamilyCode: TThostFtdcInstrumentIDType;
    Leg2ProdFamilyCode: TThostFtdcInstrumentIDType;
    Leg1PropFactor: TThostFtdcCommonIntType;
    Leg2PropFactor: TThostFtdcCommonIntType;
    CommodityGroupID: TThostFtdcCommodityGroupIDType;
    CommodityGroupName: TThostFtdcInstrumentNameType;
  end;
  {$IF SizeOf(TThostFtdcRULEInterParameterField) <> 232}{$MESSAGE Error 'struct TThostFtdcRULEInterParameterField size mismatch: expect 232'}{$IFEND}

  PThostFtdcQryRULEInstrParameterField = ^TThostFtdcQryRULEInstrParameterField;
  TThostFtdcQryRULEInstrParameterField = record
    ExchangeID: TThostFtdcExchangeIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryRULEInstrParameterField) <> 90}{$MESSAGE Error 'struct TThostFtdcQryRULEInstrParameterField size mismatch: expect 90'}{$IFEND}

  PThostFtdcQryRULEIntraParameterField = ^TThostFtdcQryRULEIntraParameterField;
  TThostFtdcQryRULEIntraParameterField = record
    ExchangeID: TThostFtdcExchangeIDType;
    ProdFamilyCode: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryRULEIntraParameterField) <> 90}{$MESSAGE Error 'struct TThostFtdcQryRULEIntraParameterField size mismatch: expect 90'}{$IFEND}

  PThostFtdcQryRULEInterParameterField = ^TThostFtdcQryRULEInterParameterField;
  TThostFtdcQryRULEInterParameterField = record
    ExchangeID: TThostFtdcExchangeIDType;
    Leg1ProdFamilyCode: TThostFtdcInstrumentIDType;
    Leg2ProdFamilyCode: TThostFtdcInstrumentIDType;
    CommodityGroupID: TThostFtdcCommodityGroupIDType;
  end;
  {$IF SizeOf(TThostFtdcQryRULEInterParameterField) <> 176}{$MESSAGE Error 'struct TThostFtdcQryRULEInterParameterField size mismatch: expect 176'}{$IFEND}

  PThostFtdcInvestorProdRULEMarginField = ^TThostFtdcInvestorProdRULEMarginField;
  TThostFtdcInvestorProdRULEMarginField = record
    ExchangeID: TThostFtdcExchangeIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ProdFamilyCode: TThostFtdcInstrumentIDType;
    InstrumentClass: TThostFtdcInstrumentClassType;
    CommodityGroupID: TThostFtdcCommodityGroupIDType;
    BStdPosition: TThostFtdcStdPositionType;
    SStdPosition: TThostFtdcStdPositionType;
    BStdOpenFrozen: TThostFtdcStdPositionType;
    SStdOpenFrozen: TThostFtdcStdPositionType;
    BStdCloseFrozen: TThostFtdcStdPositionType;
    SStdCloseFrozen: TThostFtdcStdPositionType;
    IntraProdStdPosition: TThostFtdcStdPositionType;
    NetStdPosition: TThostFtdcStdPositionType;
    InterProdStdPosition: TThostFtdcStdPositionType;
    SingleStdPosition: TThostFtdcStdPositionType;
    IntraProdMargin: TThostFtdcMoneyType;
    InterProdMargin: TThostFtdcMoneyType;
    SingleMargin: TThostFtdcMoneyType;
    NonCombMargin: TThostFtdcMoneyType;
    AddOnMargin: TThostFtdcMoneyType;
    ExchMargin: TThostFtdcMoneyType;
    AddOnFrozenMargin: TThostFtdcMoneyType;
    OpenFrozenMargin: TThostFtdcMoneyType;
    CloseFrozenMargin: TThostFtdcMoneyType;
    Margin: TThostFtdcMoneyType;
    FrozenMargin: TThostFtdcMoneyType;
  end;
  {$IF SizeOf(TThostFtdcInvestorProdRULEMarginField) <> 288}{$MESSAGE Error 'struct TThostFtdcInvestorProdRULEMarginField size mismatch: expect 288'}{$IFEND}

  PThostFtdcQryInvestorProdRULEMarginField = ^TThostFtdcQryInvestorProdRULEMarginField;
  TThostFtdcQryInvestorProdRULEMarginField = record
    ExchangeID: TThostFtdcExchangeIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ProdFamilyCode: TThostFtdcInstrumentIDType;
    CommodityGroupID: TThostFtdcCommodityGroupIDType;
  end;
  {$IF SizeOf(TThostFtdcQryInvestorProdRULEMarginField) <> 120}{$MESSAGE Error 'struct TThostFtdcQryInvestorProdRULEMarginField size mismatch: expect 120'}{$IFEND}

  PThostFtdcSyncDeltaSPBMPortfDefinitionField = ^TThostFtdcSyncDeltaSPBMPortfDefinitionField;
  TThostFtdcSyncDeltaSPBMPortfDefinitionField = record
    ExchangeID: TThostFtdcExchangeIDType;
    PortfolioDefID: TThostFtdcPortfolioDefIDType;
    ProdFamilyCode: TThostFtdcInstrumentIDType;
    IsSPBM: TThostFtdcBoolType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaSPBMPortfDefinitionField) <> 112}{$MESSAGE Error 'struct TThostFtdcSyncDeltaSPBMPortfDefinitionField size mismatch: expect 112'}{$IFEND}

  PThostFtdcSyncDeltaSPBMInvstPortfDefField = ^TThostFtdcSyncDeltaSPBMInvstPortfDefField;
  TThostFtdcSyncDeltaSPBMInvstPortfDefField = record
    ExchangeID: TThostFtdcExchangeIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    PortfolioDefID: TThostFtdcPortfolioDefIDType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaSPBMInvstPortfDefField) <> 48}{$MESSAGE Error 'struct TThostFtdcSyncDeltaSPBMInvstPortfDefField size mismatch: expect 48'}{$IFEND}

  PThostFtdcSyncDeltaSPBMFutureParameterField = ^TThostFtdcSyncDeltaSPBMFutureParameterField;
  TThostFtdcSyncDeltaSPBMFutureParameterField = record
    TradingDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    ProdFamilyCode: TThostFtdcInstrumentIDType;
    Cvf: TThostFtdcVolumeMultipleType;
    TimeRange: TThostFtdcTimeRangeType;
    MarginRate: TThostFtdcRatioType;
    LockRateX: TThostFtdcRatioType;
    AddOnRate: TThostFtdcRatioType;
    PreSettlementPrice: TThostFtdcPriceType;
    AddOnLockRateX2: TThostFtdcRatioType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaSPBMFutureParameterField) <> 240}{$MESSAGE Error 'struct TThostFtdcSyncDeltaSPBMFutureParameterField size mismatch: expect 240'}{$IFEND}

  PThostFtdcSyncDeltaSPBMOptionParameterField = ^TThostFtdcSyncDeltaSPBMOptionParameterField;
  TThostFtdcSyncDeltaSPBMOptionParameterField = record
    TradingDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    ProdFamilyCode: TThostFtdcInstrumentIDType;
    Cvf: TThostFtdcVolumeMultipleType;
    DownPrice: TThostFtdcPriceType;
    Delta: TThostFtdcDeltaType;
    SlimiDelta: TThostFtdcDeltaType;
    PreSettlementPrice: TThostFtdcPriceType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaSPBMOptionParameterField) <> 224}{$MESSAGE Error 'struct TThostFtdcSyncDeltaSPBMOptionParameterField size mismatch: expect 224'}{$IFEND}

  PThostFtdcSyncDeltaSPBMIntraParameterField = ^TThostFtdcSyncDeltaSPBMIntraParameterField;
  TThostFtdcSyncDeltaSPBMIntraParameterField = record
    TradingDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    ProdFamilyCode: TThostFtdcInstrumentIDType;
    IntraRateY: TThostFtdcRatioType;
    AddOnIntraRateY2: TThostFtdcRatioType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaSPBMIntraParameterField) <> 128}{$MESSAGE Error 'struct TThostFtdcSyncDeltaSPBMIntraParameterField size mismatch: expect 128'}{$IFEND}

  PThostFtdcSyncDeltaSPBMInterParameterField = ^TThostFtdcSyncDeltaSPBMInterParameterField;
  TThostFtdcSyncDeltaSPBMInterParameterField = record
    TradingDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    SpreadId: TThostFtdcSpreadIdType;
    InterRateZ: TThostFtdcRatioType;
    Leg1ProdFamilyCode: TThostFtdcInstrumentIDType;
    Leg2ProdFamilyCode: TThostFtdcInstrumentIDType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaSPBMInterParameterField) <> 200}{$MESSAGE Error 'struct TThostFtdcSyncDeltaSPBMInterParameterField size mismatch: expect 200'}{$IFEND}

  PThostFtdcSyncDeltaSPBMAddOnInterParamField = ^TThostFtdcSyncDeltaSPBMAddOnInterParamField;
  TThostFtdcSyncDeltaSPBMAddOnInterParamField = record
    TradingDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    SpreadId: TThostFtdcSpreadIdType;
    AddOnInterRateZ2: TThostFtdcRatioType;
    Leg1ProdFamilyCode: TThostFtdcInstrumentIDType;
    Leg2ProdFamilyCode: TThostFtdcInstrumentIDType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaSPBMAddOnInterParamField) <> 200}{$MESSAGE Error 'struct TThostFtdcSyncDeltaSPBMAddOnInterParamField size mismatch: expect 200'}{$IFEND}

  PThostFtdcSyncDeltaSPMMInstParamField = ^TThostFtdcSyncDeltaSPMMInstParamField;
  TThostFtdcSyncDeltaSPMMInstParamField = record
    ExchangeID: TThostFtdcExchangeIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    InstMarginCalID: TThostFtdcInstMarginCalIDType;
    CommodityID: TThostFtdcSPMMProductIDType;
    CommodityGroupID: TThostFtdcSPMMProductIDType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaSPMMInstParamField) <> 180}{$MESSAGE Error 'struct TThostFtdcSyncDeltaSPMMInstParamField size mismatch: expect 180'}{$IFEND}

  PThostFtdcSyncDeltaSPMMProductParamField = ^TThostFtdcSyncDeltaSPMMProductParamField;
  TThostFtdcSyncDeltaSPMMProductParamField = record
    ExchangeID: TThostFtdcExchangeIDType;
    ProductID: TThostFtdcSPMMProductIDType;
    CommodityID: TThostFtdcSPMMProductIDType;
    CommodityGroupID: TThostFtdcSPMMProductIDType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaSPMMProductParamField) <> 140}{$MESSAGE Error 'struct TThostFtdcSyncDeltaSPMMProductParamField size mismatch: expect 140'}{$IFEND}

  PThostFtdcSyncDeltaInvestorSPMMModelField = ^TThostFtdcSyncDeltaInvestorSPMMModelField;
  TThostFtdcSyncDeltaInvestorSPMMModelField = record
    ExchangeID: TThostFtdcExchangeIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    SPMMModelID: TThostFtdcSPMMModelIDType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaInvestorSPMMModelField) <> 72}{$MESSAGE Error 'struct TThostFtdcSyncDeltaInvestorSPMMModelField size mismatch: expect 72'}{$IFEND}

  PThostFtdcSyncDeltaSPMMModelParamField = ^TThostFtdcSyncDeltaSPMMModelParamField;
  TThostFtdcSyncDeltaSPMMModelParamField = record
    ExchangeID: TThostFtdcExchangeIDType;
    SPMMModelID: TThostFtdcSPMMModelIDType;
    CommodityGroupID: TThostFtdcSPMMProductIDType;
    IntraCommodityRate: TThostFtdcSPMMDiscountRatioType;
    InterCommodityRate: TThostFtdcSPMMDiscountRatioType;
    OptionDiscountRate: TThostFtdcSPMMDiscountRatioType;
    MiniMarginRatio: TThostFtdcSPMMDiscountRatioType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaSPMMModelParamField) <> 128}{$MESSAGE Error 'struct TThostFtdcSyncDeltaSPMMModelParamField size mismatch: expect 128'}{$IFEND}

  PThostFtdcSyncDeltaRCAMSCombProdInfoField = ^TThostFtdcSyncDeltaRCAMSCombProdInfoField;
  TThostFtdcSyncDeltaRCAMSCombProdInfoField = record
    TradingDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    ProductID: TThostFtdcProductIDType;
    CombProductID: TThostFtdcProductIDType;
    ProductGroupID: TThostFtdcProductIDType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaRCAMSCombProdInfoField) <> 148}{$MESSAGE Error 'struct TThostFtdcSyncDeltaRCAMSCombProdInfoField size mismatch: expect 148'}{$IFEND}

  PThostFtdcSyncDeltaRCAMSInstrParameterField = ^TThostFtdcSyncDeltaRCAMSInstrParameterField;
  TThostFtdcSyncDeltaRCAMSInstrParameterField = record
    TradingDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    ProductID: TThostFtdcProductIDType;
    HedgeRate: TThostFtdcHedgeRateType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaRCAMSInstrParameterField) <> 80}{$MESSAGE Error 'struct TThostFtdcSyncDeltaRCAMSInstrParameterField size mismatch: expect 80'}{$IFEND}

  PThostFtdcSyncDeltaRCAMSIntraParameterField = ^TThostFtdcSyncDeltaRCAMSIntraParameterField;
  TThostFtdcSyncDeltaRCAMSIntraParameterField = record
    TradingDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    CombProductID: TThostFtdcProductIDType;
    HedgeRate: TThostFtdcHedgeRateType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaRCAMSIntraParameterField) <> 80}{$MESSAGE Error 'struct TThostFtdcSyncDeltaRCAMSIntraParameterField size mismatch: expect 80'}{$IFEND}

  PThostFtdcSyncDeltaRCAMSInterParameterField = ^TThostFtdcSyncDeltaRCAMSInterParameterField;
  TThostFtdcSyncDeltaRCAMSInterParameterField = record
    TradingDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    ProductGroupID: TThostFtdcProductIDType;
    Priority: TThostFtdcRCAMSPriorityType;
    CreditRate: TThostFtdcHedgeRateType;
    CombProduct1: TThostFtdcProductIDType;
    CombProduct2: TThostFtdcProductIDType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaRCAMSInterParameterField) <> 160}{$MESSAGE Error 'struct TThostFtdcSyncDeltaRCAMSInterParameterField size mismatch: expect 160'}{$IFEND}

  PThostFtdcSyncDeltaRCAMSSOptAdjParamField = ^TThostFtdcSyncDeltaRCAMSSOptAdjParamField;
  TThostFtdcSyncDeltaRCAMSSOptAdjParamField = record
    TradingDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    CombProductID: TThostFtdcProductIDType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    AdjustValue: TThostFtdcAdjustValueType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaRCAMSSOptAdjParamField) <> 80}{$MESSAGE Error 'struct TThostFtdcSyncDeltaRCAMSSOptAdjParamField size mismatch: expect 80'}{$IFEND}

  PThostFtdcSyncDeltaRCAMSCombRuleDtlField = ^TThostFtdcSyncDeltaRCAMSCombRuleDtlField;
  TThostFtdcSyncDeltaRCAMSCombRuleDtlField = record
    TradingDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    ProdGroup: TThostFtdcProductIDType;
    RuleId: TThostFtdcRuleIdType;
    Priority: TThostFtdcRCAMSPriorityType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    CombMargin: TThostFtdcMoneyType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
    LegID: TThostFtdcLegIDType;
    LegInstrumentID: TThostFtdcInstrumentIDType;
    Direction: TThostFtdcDirectionType;
    LegMultiple: TThostFtdcLegMultipleType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaRCAMSCombRuleDtlField) <> 312}{$MESSAGE Error 'struct TThostFtdcSyncDeltaRCAMSCombRuleDtlField size mismatch: expect 312'}{$IFEND}

  PThostFtdcSyncDeltaRCAMSInvstCombPosField = ^TThostFtdcSyncDeltaRCAMSInvstCombPosField;
  TThostFtdcSyncDeltaRCAMSInvstCombPosField = record
    ExchangeID: TThostFtdcExchangeIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    PosiDirection: TThostFtdcPosiDirectionType;
    CombInstrumentID: TThostFtdcInstrumentIDType;
    LegID: TThostFtdcLegIDType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
    TotalAmt: TThostFtdcVolumeType;
    ExchMargin: TThostFtdcMoneyType;
    Margin: TThostFtdcMoneyType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaRCAMSInvstCombPosField) <> 320}{$MESSAGE Error 'struct TThostFtdcSyncDeltaRCAMSInvstCombPosField size mismatch: expect 320'}{$IFEND}

  PThostFtdcSyncDeltaRULEInstrParameterField = ^TThostFtdcSyncDeltaRULEInstrParameterField;
  TThostFtdcSyncDeltaRULEInstrParameterField = record
    TradingDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    InstrumentClass: TThostFtdcInstrumentClassType;
    StdInstrumentID: TThostFtdcInstrumentIDType;
    BSpecRatio: TThostFtdcRatioType;
    SSpecRatio: TThostFtdcRatioType;
    BHedgeRatio: TThostFtdcRatioType;
    SHedgeRatio: TThostFtdcRatioType;
    BAddOnMargin: TThostFtdcMoneyType;
    SAddOnMargin: TThostFtdcMoneyType;
    CommodityGroupID: TThostFtdcCommodityGroupIDType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaRULEInstrParameterField) <> 248}{$MESSAGE Error 'struct TThostFtdcSyncDeltaRULEInstrParameterField size mismatch: expect 248'}{$IFEND}

  PThostFtdcSyncDeltaRULEIntraParameterField = ^TThostFtdcSyncDeltaRULEIntraParameterField;
  TThostFtdcSyncDeltaRULEIntraParameterField = record
    TradingDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    ProdFamilyCode: TThostFtdcInstrumentIDType;
    StdInstrumentID: TThostFtdcInstrumentIDType;
    StdInstrMargin: TThostFtdcMoneyType;
    UsualIntraRate: TThostFtdcRatioType;
    DeliveryIntraRate: TThostFtdcRatioType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaRULEIntraParameterField) <> 216}{$MESSAGE Error 'struct TThostFtdcSyncDeltaRULEIntraParameterField size mismatch: expect 216'}{$IFEND}

  PThostFtdcSyncDeltaRULEInterParameterField = ^TThostFtdcSyncDeltaRULEInterParameterField;
  TThostFtdcSyncDeltaRULEInterParameterField = record
    TradingDay: TThostFtdcDateType;
    ExchangeID: TThostFtdcExchangeIDType;
    SpreadId: TThostFtdcSpreadIdType;
    InterRate: TThostFtdcRatioType;
    Leg1ProdFamilyCode: TThostFtdcInstrumentIDType;
    Leg2ProdFamilyCode: TThostFtdcInstrumentIDType;
    Leg1PropFactor: TThostFtdcCommonIntType;
    Leg2PropFactor: TThostFtdcCommonIntType;
    CommodityGroupID: TThostFtdcCommodityGroupIDType;
    CommodityGroupName: TThostFtdcInstrumentNameType;
    ActionDirection: TThostFtdcActionDirectionType;
    SyncDeltaSequenceNo: TThostFtdcSequenceNoType;
  end;
  {$IF SizeOf(TThostFtdcSyncDeltaRULEInterParameterField) <> 240}{$MESSAGE Error 'struct TThostFtdcSyncDeltaRULEInterParameterField size mismatch: expect 240'}{$IFEND}

  PThostFtdcIpAddrParamField = ^TThostFtdcIpAddrParamField;
  TThostFtdcIpAddrParamField = record
    BrokerID: TThostFtdcBrokerIDType;
    Address: TThostFtdcIpAddrType;
    DRIdentityID: TThostFtdcDRIdentityIDType;
    DRIdentityName: TThostFtdcDRIdentityNameType;
    AddrSrvMode: TThostFtdcAddrSrvModeType;
    AddrVer: TThostFtdcAddrVerType;
    AddrNo: TThostFtdcCommonIntType;
    AddrName: TThostFtdcAddrNameType;
    IsSM: TThostFtdcBoolType;
    IsLocalAddr: TThostFtdcBoolType;
    Remark: TThostFtdcAddrRemarkType;
    Site: TThostFtdcSiteType;
    NetOperator: TThostFtdcNetOperatorType;
    SysName: TThostFtdcAddrNameType;
  end;
  {$IF SizeOf(TThostFtdcIpAddrParamField) <> 580}{$MESSAGE Error 'struct TThostFtdcIpAddrParamField size mismatch: expect 580'}{$IFEND}

  PThostFtdcQryIpAddrParamField = ^TThostFtdcQryIpAddrParamField;
  TThostFtdcQryIpAddrParamField = record
    BrokerID: TThostFtdcBrokerIDType;
  end;
  {$IF SizeOf(TThostFtdcQryIpAddrParamField) <> 11}{$MESSAGE Error 'struct TThostFtdcQryIpAddrParamField size mismatch: expect 11'}{$IFEND}

  PThostFtdcTGIpAddrParamField = ^TThostFtdcTGIpAddrParamField;
  TThostFtdcTGIpAddrParamField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    Address: TThostFtdcIpAddrType;
    DRIdentityID: TThostFtdcDRIdentityIDType;
    DRIdentityName: TThostFtdcDRIdentityNameType;
    AddrSrvMode: TThostFtdcAddrSrvModeType;
    AddrVer: TThostFtdcAddrVerType;
    AddrNo: TThostFtdcCommonIntType;
    AddrName: TThostFtdcAddrNameType;
    IsSM: TThostFtdcBoolType;
    IsLocalAddr: TThostFtdcBoolType;
    Remark: TThostFtdcAddrRemarkType;
    Site: TThostFtdcSiteType;
    NetOperator: TThostFtdcNetOperatorType;
    SysName: TThostFtdcAddrNameType;
  end;
  {$IF SizeOf(TThostFtdcTGIpAddrParamField) <> 596}{$MESSAGE Error 'struct TThostFtdcTGIpAddrParamField size mismatch: expect 596'}{$IFEND}

  PThostFtdcQryTGIpAddrParamField = ^TThostFtdcQryTGIpAddrParamField;
  TThostFtdcQryTGIpAddrParamField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    AppID: TThostFtdcAppIDType;
  end;
  {$IF SizeOf(TThostFtdcQryTGIpAddrParamField) <> 60}{$MESSAGE Error 'struct TThostFtdcQryTGIpAddrParamField size mismatch: expect 60'}{$IFEND}

  PThostFtdcTGSessionQryStatusField = ^TThostFtdcTGSessionQryStatusField;
  TThostFtdcTGSessionQryStatusField = record
    LastQryFreq: TThostFtdcCommonIntType;
    QryStatus: TThostFtdcTGSessionQryStatusType;
  end;
  {$IF SizeOf(TThostFtdcTGSessionQryStatusField) <> 8}{$MESSAGE Error 'struct TThostFtdcTGSessionQryStatusField size mismatch: expect 8'}{$IFEND}

  PThostFtdcLocalAddrConfigField = ^TThostFtdcLocalAddrConfigField;
  TThostFtdcLocalAddrConfigField = record
    BrokerID: TThostFtdcBrokerIDType;
    PeerAddr: TThostFtdcIpAddrType;
    NetMask: TThostFtdcIpAddrType;
    DRIdentityID: TThostFtdcDRIdentityIDType;
    LocalAddress: TThostFtdcIpAddrType;
  end;
  {$IF SizeOf(TThostFtdcLocalAddrConfigField) <> 408}{$MESSAGE Error 'struct TThostFtdcLocalAddrConfigField size mismatch: expect 408'}{$IFEND}

  PThostFtdcQryLocalAddrConfigField = ^TThostFtdcQryLocalAddrConfigField;
  TThostFtdcQryLocalAddrConfigField = record
    BrokerID: TThostFtdcBrokerIDType;
  end;
  {$IF SizeOf(TThostFtdcQryLocalAddrConfigField) <> 11}{$MESSAGE Error 'struct TThostFtdcQryLocalAddrConfigField size mismatch: expect 11'}{$IFEND}

  PThostFtdcReqQueryBankAccountBySecField = ^TThostFtdcReqQueryBankAccountBySecField;
  TThostFtdcReqQueryBankAccountBySecField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    CustomerName: TThostFtdcIndividualNameType;
    IdCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    CustType: TThostFtdcCustTypeType;
    BankAccount: TThostFtdcBankAccountType;
    BankPassWord: TThostFtdcPasswordType;
    AccountID: TThostFtdcAccountIDType;
    Password: TThostFtdcPasswordType;
    FutureSerial: TThostFtdcFutureSerialType;
    InstallID: TThostFtdcInstallIDType;
    UserID: TThostFtdcUserIDType;
    VerifyCertNoFlag: TThostFtdcYesNoIndicatorType;
    CurrencyID: TThostFtdcCurrencyIDType;
    Digest: TThostFtdcDigestType;
    BankAccType: TThostFtdcBankAccTypeType;
    DeviceID: TThostFtdcDeviceIDType;
    BankSecuAccType: TThostFtdcBankAccTypeType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    BankSecuAcc: TThostFtdcBankAccountType;
    BankPwdFlag: TThostFtdcPwdFlagType;
    SecuPwdFlag: TThostFtdcPwdFlagType;
    OperNo: TThostFtdcOperNoType;
    RequestID: TThostFtdcRequestIDType;
    TID: TThostFtdcTIDType;
    LongCustomerName: TThostFtdcLongIndividualNameType;
    DRIdentityID: TThostFtdcDRIdentityIDType;
    SecFutureSerial: TThostFtdcFutureSerialType;
  end;
  {$IF SizeOf(TThostFtdcReqQueryBankAccountBySecField) <> 696}{$MESSAGE Error 'struct TThostFtdcReqQueryBankAccountBySecField size mismatch: expect 696'}{$IFEND}

  PThostFtdcRspQueryBankAccountBySecField = ^TThostFtdcRspQueryBankAccountBySecField;
  TThostFtdcRspQueryBankAccountBySecField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    CustomerName: TThostFtdcIndividualNameType;
    IdCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    CustType: TThostFtdcCustTypeType;
    BankAccount: TThostFtdcBankAccountType;
    BankPassWord: TThostFtdcPasswordType;
    AccountID: TThostFtdcAccountIDType;
    Password: TThostFtdcPasswordType;
    FutureSerial: TThostFtdcFutureSerialType;
    InstallID: TThostFtdcInstallIDType;
    UserID: TThostFtdcUserIDType;
    VerifyCertNoFlag: TThostFtdcYesNoIndicatorType;
    CurrencyID: TThostFtdcCurrencyIDType;
    Digest: TThostFtdcDigestType;
    BankAccType: TThostFtdcBankAccTypeType;
    DeviceID: TThostFtdcDeviceIDType;
    BankSecuAccType: TThostFtdcBankAccTypeType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    BankSecuAcc: TThostFtdcBankAccountType;
    BankPwdFlag: TThostFtdcPwdFlagType;
    SecuPwdFlag: TThostFtdcPwdFlagType;
    OperNo: TThostFtdcOperNoType;
    RequestID: TThostFtdcRequestIDType;
    TID: TThostFtdcTIDType;
    BankUseAmount: TThostFtdcTradeAmountType;
    BankFetchAmount: TThostFtdcTradeAmountType;
    LongCustomerName: TThostFtdcLongIndividualNameType;
    DRIdentityID: TThostFtdcDRIdentityIDType;
    SecFutureSerial: TThostFtdcFutureSerialType;
  end;
  {$IF SizeOf(TThostFtdcRspQueryBankAccountBySecField) <> 720}{$MESSAGE Error 'struct TThostFtdcRspQueryBankAccountBySecField size mismatch: expect 720'}{$IFEND}

  PThostFtdcReqTransferBySecField = ^TThostFtdcReqTransferBySecField;
  TThostFtdcReqTransferBySecField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    CustomerName: TThostFtdcIndividualNameType;
    IdCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    CustType: TThostFtdcCustTypeType;
    BankAccount: TThostFtdcBankAccountType;
    BankPassWord: TThostFtdcPasswordType;
    AccountID: TThostFtdcAccountIDType;
    Password: TThostFtdcPasswordType;
    InstallID: TThostFtdcInstallIDType;
    FutureSerial: TThostFtdcFutureSerialType;
    UserID: TThostFtdcUserIDType;
    VerifyCertNoFlag: TThostFtdcYesNoIndicatorType;
    CurrencyID: TThostFtdcCurrencyIDType;
    TradeAmount: TThostFtdcTradeAmountType;
    FutureFetchAmount: TThostFtdcTradeAmountType;
    FeePayFlag: TThostFtdcFeePayFlagType;
    CustFee: TThostFtdcCustFeeType;
    BrokerFee: TThostFtdcFutureFeeType;
    Message: TThostFtdcAddInfoType;
    Digest: TThostFtdcDigestType;
    BankAccType: TThostFtdcBankAccTypeType;
    DeviceID: TThostFtdcDeviceIDType;
    BankSecuAccType: TThostFtdcBankAccTypeType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    BankSecuAcc: TThostFtdcBankAccountType;
    BankPwdFlag: TThostFtdcPwdFlagType;
    SecuPwdFlag: TThostFtdcPwdFlagType;
    OperNo: TThostFtdcOperNoType;
    RequestID: TThostFtdcRequestIDType;
    TID: TThostFtdcTIDType;
    TransferStatus: TThostFtdcTransferStatusType;
    LongCustomerName: TThostFtdcLongIndividualNameType;
    DRIdentityID: TThostFtdcDRIdentityIDType;
    SecFutureSerial: TThostFtdcFutureSerialType;
  end;
  {$IF SizeOf(TThostFtdcReqTransferBySecField) <> 872}{$MESSAGE Error 'struct TThostFtdcReqTransferBySecField size mismatch: expect 872'}{$IFEND}

  PThostFtdcRspTransferBySecField = ^TThostFtdcRspTransferBySecField;
  TThostFtdcRspTransferBySecField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    CustomerName: TThostFtdcIndividualNameType;
    IdCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    CustType: TThostFtdcCustTypeType;
    BankAccount: TThostFtdcBankAccountType;
    BankPassWord: TThostFtdcPasswordType;
    AccountID: TThostFtdcAccountIDType;
    Password: TThostFtdcPasswordType;
    InstallID: TThostFtdcInstallIDType;
    FutureSerial: TThostFtdcFutureSerialType;
    UserID: TThostFtdcUserIDType;
    VerifyCertNoFlag: TThostFtdcYesNoIndicatorType;
    CurrencyID: TThostFtdcCurrencyIDType;
    TradeAmount: TThostFtdcTradeAmountType;
    FutureFetchAmount: TThostFtdcTradeAmountType;
    FeePayFlag: TThostFtdcFeePayFlagType;
    CustFee: TThostFtdcCustFeeType;
    BrokerFee: TThostFtdcFutureFeeType;
    Message: TThostFtdcAddInfoType;
    Digest: TThostFtdcDigestType;
    BankAccType: TThostFtdcBankAccTypeType;
    DeviceID: TThostFtdcDeviceIDType;
    BankSecuAccType: TThostFtdcBankAccTypeType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    BankSecuAcc: TThostFtdcBankAccountType;
    BankPwdFlag: TThostFtdcPwdFlagType;
    SecuPwdFlag: TThostFtdcPwdFlagType;
    OperNo: TThostFtdcOperNoType;
    RequestID: TThostFtdcRequestIDType;
    TID: TThostFtdcTIDType;
    TransferStatus: TThostFtdcTransferStatusType;
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
    LongCustomerName: TThostFtdcLongIndividualNameType;
    DRIdentityID: TThostFtdcDRIdentityIDType;
    SecFutureSerial: TThostFtdcFutureSerialType;
  end;
  {$IF SizeOf(TThostFtdcRspTransferBySecField) <> 960}{$MESSAGE Error 'struct TThostFtdcRspTransferBySecField size mismatch: expect 960'}{$IFEND}

  PThostFtdcNotifyQueryFutureAccountBySecField = ^TThostFtdcNotifyQueryFutureAccountBySecField;
  TThostFtdcNotifyQueryFutureAccountBySecField = record
    TradeCode: TThostFtdcTradeCodeType;
    BankID: TThostFtdcBankIDType;
    BankBranchID: TThostFtdcBankBrchIDType;
    BrokerID: TThostFtdcBrokerIDType;
    BrokerBranchID: TThostFtdcFutureBranchIDType;
    TradeDate: TThostFtdcTradeDateType;
    TradeTime: TThostFtdcTradeTimeType;
    BankSerial: TThostFtdcBankSerialType;
    TradingDay: TThostFtdcTradeDateType;
    PlateSerial: TThostFtdcSerialType;
    LastFragment: TThostFtdcLastFragmentType;
    SessionID: TThostFtdcSessionIDType;
    CustomerName: TThostFtdcIndividualNameType;
    IdCardType: TThostFtdcIdCardTypeType;
    IdentifiedCardNo: TThostFtdcIdentifiedCardNoType;
    CustType: TThostFtdcCustTypeType;
    BankAccount: TThostFtdcBankAccountType;
    BankPassWord: TThostFtdcPasswordType;
    AccountID: TThostFtdcAccountIDType;
    Password: TThostFtdcPasswordType;
    FutureSerial: TThostFtdcFutureSerialType;
    InstallID: TThostFtdcInstallIDType;
    UserID: TThostFtdcUserIDType;
    VerifyCertNoFlag: TThostFtdcYesNoIndicatorType;
    CurrencyID: TThostFtdcCurrencyIDType;
    Digest: TThostFtdcDigestType;
    BankAccType: TThostFtdcBankAccTypeType;
    DeviceID: TThostFtdcDeviceIDType;
    BankSecuAccType: TThostFtdcBankAccTypeType;
    BrokerIDByBank: TThostFtdcBankCodingForFutureType;
    BankSecuAcc: TThostFtdcBankAccountType;
    BankPwdFlag: TThostFtdcPwdFlagType;
    SecuPwdFlag: TThostFtdcPwdFlagType;
    OperNo: TThostFtdcOperNoType;
    RequestID: TThostFtdcRequestIDType;
    TID: TThostFtdcTIDType;
    BankUseAmount: TThostFtdcTradeAmountType;
    BankFetchAmount: TThostFtdcTradeAmountType;
    ErrorID: TThostFtdcErrorIDType;
    ErrorMsg: TThostFtdcErrorMsgType;
    LongCustomerName: TThostFtdcLongIndividualNameType;
    DRIdentityID: TThostFtdcDRIdentityIDType;
    SecFutureSerial: TThostFtdcFutureSerialType;
  end;
  {$IF SizeOf(TThostFtdcNotifyQueryFutureAccountBySecField) <> 800}{$MESSAGE Error 'struct TThostFtdcNotifyQueryFutureAccountBySecField size mismatch: expect 800'}{$IFEND}

  PThostFtdcExitEmergencyField = ^TThostFtdcExitEmergencyField;
  TThostFtdcExitEmergencyField = record
    BrokerID: TThostFtdcBrokerIDType;
  end;
  {$IF SizeOf(TThostFtdcExitEmergencyField) <> 11}{$MESSAGE Error 'struct TThostFtdcExitEmergencyField size mismatch: expect 11'}{$IFEND}

  PThostFtdcInvestorPortfMarginModelField = ^TThostFtdcInvestorPortfMarginModelField;
  TThostFtdcInvestorPortfMarginModelField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    MarginModelID: TThostFtdcInvestorIDType;
  end;
  {$IF SizeOf(TThostFtdcInvestorPortfMarginModelField) <> 37}{$MESSAGE Error 'struct TThostFtdcInvestorPortfMarginModelField size mismatch: expect 37'}{$IFEND}

  PThostFtdcInvestorPortfSettingField = ^TThostFtdcInvestorPortfSettingField;
  TThostFtdcInvestorPortfSettingField = record
    ExchangeID: TThostFtdcExchangeIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    HedgeFlag: TThostFtdcHedgeFlagType;
    UsePortf: TThostFtdcBoolType;
  end;
  {$IF SizeOf(TThostFtdcInvestorPortfSettingField) <> 40}{$MESSAGE Error 'struct TThostFtdcInvestorPortfSettingField size mismatch: expect 40'}{$IFEND}

  PThostFtdcQryInvestorPortfSettingField = ^TThostFtdcQryInvestorPortfSettingField;
  TThostFtdcQryInvestorPortfSettingField = record
    ExchangeID: TThostFtdcExchangeIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
  end;
  {$IF SizeOf(TThostFtdcQryInvestorPortfSettingField) <> 33}{$MESSAGE Error 'struct TThostFtdcQryInvestorPortfSettingField size mismatch: expect 33'}{$IFEND}

  PThostFtdcUserPasswordUpdateFromSecField = ^TThostFtdcUserPasswordUpdateFromSecField;
  TThostFtdcUserPasswordUpdateFromSecField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    OldPassword: TThostFtdcPasswordType;
    NewPassword: TThostFtdcPasswordType;
    FromSec: TThostFtdcDRIdentityIDType;
  end;
  {$IF SizeOf(TThostFtdcUserPasswordUpdateFromSecField) <> 116}{$MESSAGE Error 'struct TThostFtdcUserPasswordUpdateFromSecField size mismatch: expect 116'}{$IFEND}

  PThostFtdcSettlementInfoConfirmFromSecField = ^TThostFtdcSettlementInfoConfirmFromSecField;
  TThostFtdcSettlementInfoConfirmFromSecField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ConfirmDate: TThostFtdcDateType;
    ConfirmTime: TThostFtdcTimeType;
    FromSec: TThostFtdcDRIdentityIDType;
  end;
  {$IF SizeOf(TThostFtdcSettlementInfoConfirmFromSecField) <> 48}{$MESSAGE Error 'struct TThostFtdcSettlementInfoConfirmFromSecField size mismatch: expect 48'}{$IFEND}

  PThostFtdcTradingAccountPasswordUpdateFromSecField = ^TThostFtdcTradingAccountPasswordUpdateFromSecField;
  TThostFtdcTradingAccountPasswordUpdateFromSecField = record
    BrokerID: TThostFtdcBrokerIDType;
    AccountID: TThostFtdcAccountIDType;
    OldPassword: TThostFtdcPasswordType;
    NewPassword: TThostFtdcPasswordType;
    CurrencyID: TThostFtdcCurrencyIDType;
    FromSec: TThostFtdcDRIdentityIDType;
  end;
  {$IF SizeOf(TThostFtdcTradingAccountPasswordUpdateFromSecField) <> 116}{$MESSAGE Error 'struct TThostFtdcTradingAccountPasswordUpdateFromSecField size mismatch: expect 116'}{$IFEND}

  PThostFtdcRiskForbiddenRightField = ^TThostFtdcRiskForbiddenRightField;
  TThostFtdcRiskForbiddenRightField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    UserID: TThostFtdcUserIDType;
  end;
  {$IF SizeOf(TThostFtdcRiskForbiddenRightField) <> 121}{$MESSAGE Error 'struct TThostFtdcRiskForbiddenRightField size mismatch: expect 121'}{$IFEND}

  PThostFtdcInvestorInfoCommRecField = ^TThostFtdcInvestorInfoCommRecField;
  TThostFtdcInvestorInfoCommRecField = record
    ExchangeID: TThostFtdcExchangeIDType;
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    OrderCount: TThostFtdcVolumeType;
    OrderActionCount: TThostFtdcVolumeType;
    ForQuoteCnt: TThostFtdcVolumeType;
    InfoComm: TThostFtdcMoneyType;
    IsOptSeries: TThostFtdcBoolType;
    ProductID: TThostFtdcProductIDType;
    InfoCnt: TThostFtdcVolumeType;
  end;
  {$IF SizeOf(TThostFtdcInvestorInfoCommRecField) <> 192}{$MESSAGE Error 'struct TThostFtdcInvestorInfoCommRecField size mismatch: expect 192'}{$IFEND}

  PThostFtdcQryInvestorInfoCommRecField = ^TThostFtdcQryInvestorInfoCommRecField;
  TThostFtdcQryInvestorInfoCommRecField = record
    InvestorID: TThostFtdcInvestorIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    BrokerID: TThostFtdcBrokerIDType;
  end;
  {$IF SizeOf(TThostFtdcQryInvestorInfoCommRecField) <> 105}{$MESSAGE Error 'struct TThostFtdcQryInvestorInfoCommRecField size mismatch: expect 105'}{$IFEND}

  PThostFtdcCombLegField = ^TThostFtdcCombLegField;
  TThostFtdcCombLegField = record
    CombInstrumentID: TThostFtdcInstrumentIDType;
    LegID: TThostFtdcLegIDType;
    LegInstrumentID: TThostFtdcInstrumentIDType;
    Direction: TThostFtdcDirectionType;
    LegMultiple: TThostFtdcLegMultipleType;
    ImplyLevel: TThostFtdcImplyLevelType;
  end;
  {$IF SizeOf(TThostFtdcCombLegField) <> 180}{$MESSAGE Error 'struct TThostFtdcCombLegField size mismatch: expect 180'}{$IFEND}

  PThostFtdcQryCombLegField = ^TThostFtdcQryCombLegField;
  TThostFtdcQryCombLegField = record
    LegInstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryCombLegField) <> 81}{$MESSAGE Error 'struct TThostFtdcQryCombLegField size mismatch: expect 81'}{$IFEND}

  PThostFtdcInputOffsetSettingField = ^TThostFtdcInputOffsetSettingField;
  TThostFtdcInputOffsetSettingField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    UnderlyingInstrID: TThostFtdcInstrumentIDType;
    ProductID: TThostFtdcProductIDType;
    OffsetType: TThostFtdcOffsetTypeType;
    Volume: TThostFtdcVolumeType;
    IsOffset: TThostFtdcBoolType;
    RequestID: TThostFtdcRequestIDType;
    UserID: TThostFtdcUserIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    IPAddress: TThostFtdcIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
  end;
  {$IF SizeOf(TThostFtdcInputOffsetSettingField) <> 320}{$MESSAGE Error 'struct TThostFtdcInputOffsetSettingField size mismatch: expect 320'}{$IFEND}

  PThostFtdcOffsetSettingField = ^TThostFtdcOffsetSettingField;
  TThostFtdcOffsetSettingField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    UnderlyingInstrID: TThostFtdcInstrumentIDType;
    ProductID: TThostFtdcProductIDType;
    OffsetType: TThostFtdcOffsetTypeType;
    Volume: TThostFtdcVolumeType;
    IsOffset: TThostFtdcBoolType;
    RequestID: TThostFtdcRequestIDType;
    UserID: TThostFtdcUserIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    IPAddress: TThostFtdcIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
    ExchangeSerialNo: TThostFtdcExchangeInstIDType;
    ExchangeProductID: TThostFtdcProductIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    OrderSubmitStatus: TThostFtdcOrderSubmitStatusType;
    TradingDay: TThostFtdcDateType;
    SettlementID: TThostFtdcSettlementIDType;
    InsertDate: TThostFtdcDateType;
    InsertTime: TThostFtdcTimeType;
    CancelTime: TThostFtdcTimeType;
    ExecResult: TThostFtdcExecResultType;
    SequenceNo: TThostFtdcSequenceNoType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    StatusMsg: TThostFtdcErrorMsgType;
    ActiveUserID: TThostFtdcUserIDType;
    BrokerOffsetSettingSeq: TThostFtdcSequenceNoType;
    ApplySrc: TThostFtdcApplySrcType;
  end;
  {$IF SizeOf(TThostFtdcOffsetSettingField) <> 736}{$MESSAGE Error 'struct TThostFtdcOffsetSettingField size mismatch: expect 736'}{$IFEND}

  PThostFtdcCancelOffsetSettingField = ^TThostFtdcCancelOffsetSettingField;
  TThostFtdcCancelOffsetSettingField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    UnderlyingInstrID: TThostFtdcInstrumentIDType;
    ProductID: TThostFtdcProductIDType;
    OffsetType: TThostFtdcOffsetTypeType;
    Volume: TThostFtdcVolumeType;
    IsOffset: TThostFtdcBoolType;
    RequestID: TThostFtdcRequestIDType;
    UserID: TThostFtdcUserIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    IPAddress: TThostFtdcIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
    ExchangeSerialNo: TThostFtdcExchangeInstIDType;
    ExchangeProductID: TThostFtdcProductIDType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    OrderActionStatus: TThostFtdcOrderActionStatusType;
    StatusMsg: TThostFtdcErrorMsgType;
    ActionLocalID: TThostFtdcOrderLocalIDType;
    ActionDate: TThostFtdcDateType;
    ActionTime: TThostFtdcTimeType;
  end;
  {$IF SizeOf(TThostFtdcCancelOffsetSettingField) <> 684}{$MESSAGE Error 'struct TThostFtdcCancelOffsetSettingField size mismatch: expect 684'}{$IFEND}

  PThostFtdcQryOffsetSettingField = ^TThostFtdcQryOffsetSettingField;
  TThostFtdcQryOffsetSettingField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ProductID: TThostFtdcProductIDType;
    OffsetType: TThostFtdcOffsetTypeType;
  end;
  {$IF SizeOf(TThostFtdcQryOffsetSettingField) <> 66}{$MESSAGE Error 'struct TThostFtdcQryOffsetSettingField size mismatch: expect 66'}{$IFEND}

  PThostFtdcAddrAppIDRelationField = ^TThostFtdcAddrAppIDRelationField;
  TThostFtdcAddrAppIDRelationField = record
    BrokerID: TThostFtdcBrokerIDType;
    Address: TThostFtdcIpAddrType;
    DRIdentityID: TThostFtdcDRIdentityIDType;
    AppID: TThostFtdcAppIDType;
  end;
  {$IF SizeOf(TThostFtdcAddrAppIDRelationField) <> 180}{$MESSAGE Error 'struct TThostFtdcAddrAppIDRelationField size mismatch: expect 180'}{$IFEND}

  PThostFtdcQryAddrAppIDRelationField = ^TThostFtdcQryAddrAppIDRelationField;
  TThostFtdcQryAddrAppIDRelationField = record
    BrokerID: TThostFtdcBrokerIDType;
  end;
  {$IF SizeOf(TThostFtdcQryAddrAppIDRelationField) <> 11}{$MESSAGE Error 'struct TThostFtdcQryAddrAppIDRelationField size mismatch: expect 11'}{$IFEND}

  PThostFtdcWechatUserSystemInfoField = ^TThostFtdcWechatUserSystemInfoField;
  TThostFtdcWechatUserSystemInfoField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    WechatCltSysInfoLen: TThostFtdcSystemInfoLenType;
    WechatCltSysInfo: TThostFtdcClientSystemInfoType;
    ClientIPPort: TThostFtdcIPPortType;
    ClientLoginTime: TThostFtdcTimeType;
    ClientAppID: TThostFtdcAppIDType;
    ClientPublicIP: TThostFtdcIPAddressType;
    ClientLoginRemark: TThostFtdcClientLoginRemarkType;
  end;
  {$IF SizeOf(TThostFtdcWechatUserSystemInfoField) <> 540}{$MESSAGE Error 'struct TThostFtdcWechatUserSystemInfoField size mismatch: expect 540'}{$IFEND}

  PThostFtdcInvestorReserveInfoField = ^TThostFtdcInvestorReserveInfoField;
  TThostFtdcInvestorReserveInfoField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    ReserveInfo: TThostFtdcReserveInfoType;
  end;
  {$IF SizeOf(TThostFtdcInvestorReserveInfoField) <> 92}{$MESSAGE Error 'struct TThostFtdcInvestorReserveInfoField size mismatch: expect 92'}{$IFEND}

  PThostFtdcQryInvestorDepartmentFlatField = ^TThostFtdcQryInvestorDepartmentFlatField;
  TThostFtdcQryInvestorDepartmentFlatField = record
    BrokerID: TThostFtdcBrokerIDType;
  end;
  {$IF SizeOf(TThostFtdcQryInvestorDepartmentFlatField) <> 11}{$MESSAGE Error 'struct TThostFtdcQryInvestorDepartmentFlatField size mismatch: expect 11'}{$IFEND}

  PThostFtdcInvestorDepartmentFlatField = ^TThostFtdcInvestorDepartmentFlatField;
  TThostFtdcInvestorDepartmentFlatField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    DepartmentID: TThostFtdcInvestorIDType;
  end;
  {$IF SizeOf(TThostFtdcInvestorDepartmentFlatField) <> 37}{$MESSAGE Error 'struct TThostFtdcInvestorDepartmentFlatField size mismatch: expect 37'}{$IFEND}

  PThostFtdcQryDepartmentUserField = ^TThostFtdcQryDepartmentUserField;
  TThostFtdcQryDepartmentUserField = record
    BrokerID: TThostFtdcBrokerIDType;
  end;
  {$IF SizeOf(TThostFtdcQryDepartmentUserField) <> 11}{$MESSAGE Error 'struct TThostFtdcQryDepartmentUserField size mismatch: expect 11'}{$IFEND}

  PThostFtdcAppAuthenticationCodeField = ^TThostFtdcAppAuthenticationCodeField;
  TThostFtdcAppAuthenticationCodeField = record
    BrokerID: TThostFtdcBrokerIDType;
    AppID: TThostFtdcAppIDType;
    AuthCode: TThostFtdcAuthCodeType;
    PreAuthCode: TThostFtdcAuthCodeType;
    AppType: TThostFtdcAppTypeType;
  end;
  {$IF SizeOf(TThostFtdcAppAuthenticationCodeField) <> 79}{$MESSAGE Error 'struct TThostFtdcAppAuthenticationCodeField size mismatch: expect 79'}{$IFEND}

  PThostFtdcUserDRIBypassField = ^TThostFtdcUserDRIBypassField;
  TThostFtdcUserDRIBypassField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    DRIdentityID: TThostFtdcDRIdentityIDType;
  end;
  {$IF SizeOf(TThostFtdcUserDRIBypassField) <> 32}{$MESSAGE Error 'struct TThostFtdcUserDRIBypassField size mismatch: expect 32'}{$IFEND}

  PThostFtdcReqGenSMSCodeField = ^TThostFtdcReqGenSMSCodeField;
  TThostFtdcReqGenSMSCodeField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    Mobile: TThostFtdcSMSPhoneType;
  end;
  {$IF SizeOf(TThostFtdcReqGenSMSCodeField) <> 44}{$MESSAGE Error 'struct TThostFtdcReqGenSMSCodeField size mismatch: expect 44'}{$IFEND}

  PThostFtdcRspGenSMSCodeField = ^TThostFtdcRspGenSMSCodeField;
  TThostFtdcRspGenSMSCodeField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    GenTime: TThostFtdcTimeType;
  end;
  {$IF SizeOf(TThostFtdcRspGenSMSCodeField) <> 36}{$MESSAGE Error 'struct TThostFtdcRspGenSMSCodeField size mismatch: expect 36'}{$IFEND}

  PThostFtdcSMSVerifyInfoFromSecField = ^TThostFtdcSMSVerifyInfoFromSecField;
  TThostFtdcSMSVerifyInfoFromSecField = record
    BrokerID: TThostFtdcBrokerIDType;
    BrokerAbbr: TThostFtdcBrokerAbbrType;
    UserID: TThostFtdcUserIDType;
    Mobile: TThostFtdcSMSPhoneType;
    SMSCode: TThostFtdcSMSCodeType;
    CreateDate: TThostFtdcDateType;
    CreateTime: TThostFtdcTimeType;
    IsUsed: TThostFtdcBoolType;
    FromSec: TThostFtdcDRIdentityIDType;
  end;
  {$IF SizeOf(TThostFtdcSMSVerifyInfoFromSecField) <> 96}{$MESSAGE Error 'struct TThostFtdcSMSVerifyInfoFromSecField size mismatch: expect 96'}{$IFEND}

  PThostFtdcSMSVerifyConfigField = ^TThostFtdcSMSVerifyConfigField;
  TThostFtdcSMSVerifyConfigField = record
    UserID: TThostFtdcUserIDType;
    BrokerID: TThostFtdcBrokerIDType;
    Mobile: TThostFtdcSMSPhoneType;
    UseSMSVerify: TThostFtdcBoolType;
  end;
  {$IF SizeOf(TThostFtdcSMSVerifyConfigField) <> 48}{$MESSAGE Error 'struct TThostFtdcSMSVerifyConfigField size mismatch: expect 48'}{$IFEND}

  PThostFtdcSMSVerifyInfoField = ^TThostFtdcSMSVerifyInfoField;
  TThostFtdcSMSVerifyInfoField = record
    CreateTime: TThostFtdcTimeType;
    Mobile: TThostFtdcSMSPhoneType;
    SMSContent: TThostFtdcSMSContentType;
  end;
  {$IF SizeOf(TThostFtdcSMSVerifyInfoField) <> 155}{$MESSAGE Error 'struct TThostFtdcSMSVerifyInfoField size mismatch: expect 155'}{$IFEND}

  PThostFtdcInputSpdApplyField = ^TThostFtdcInputSpdApplyField;
  TThostFtdcInputSpdApplyField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    FirstLegInstrumentID: TThostFtdcInstrumentIDType;
    SecondLegInstrumentID: TThostFtdcInstrumentIDType;
    Volume: TThostFtdcVolumeType;
    Direction: TThostFtdcDirectionType;
    CmbType: TThostFtdcCmbTypeType;
    RequestID: TThostFtdcRequestIDType;
    OrderRef: TThostFtdcOrderRefType;
    IPAddress: TThostFtdcIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
  end;
  {$IF SizeOf(TThostFtdcInputSpdApplyField) <> 292}{$MESSAGE Error 'struct TThostFtdcInputSpdApplyField size mismatch: expect 292'}{$IFEND}

  PThostFtdcInputHedgeCfmField = ^TThostFtdcInputHedgeCfmField;
  TThostFtdcInputHedgeCfmField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    Volume: TThostFtdcVolumeType;
    Direction: TThostFtdcDirectionType;
    RequestID: TThostFtdcRequestIDType;
    OrderRef: TThostFtdcOrderRefType;
    IPAddress: TThostFtdcIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
  end;
  {$IF SizeOf(TThostFtdcInputHedgeCfmField) <> 212}{$MESSAGE Error 'struct TThostFtdcInputHedgeCfmField size mismatch: expect 212'}{$IFEND}

  PThostFtdcSpdApplyField = ^TThostFtdcSpdApplyField;
  TThostFtdcSpdApplyField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    FirstLegInstrumentID: TThostFtdcInstrumentIDType;
    SecondLegInstrumentID: TThostFtdcInstrumentIDType;
    UserID: TThostFtdcUserIDType;
    Volume: TThostFtdcVolumeType;
    Direction: TThostFtdcDirectionType;
    RequestID: TThostFtdcRequestIDType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    OrderRef: TThostFtdcOrderRefType;
    ActiveUserID: TThostFtdcUserIDType;
    BrokerOrderSeq: TThostFtdcSequenceNoType;
    OrderSysID: TThostFtdcOrderSysIDType;
    ApplyStatus: TThostFtdcApplyStatusType;
    SequenceNo: TThostFtdcSequenceNoType;
    InsertDate: TThostFtdcDateType;
    InsertTime: TThostFtdcTimeType;
    CancelTime: TThostFtdcTimeType;
    OrderLocalID: TThostFtdcOrderLocalIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    OrderSubmitStatus: TThostFtdcOrderSubmitStatusType;
    NotifySequence: TThostFtdcSequenceNoType;
    TradingDay: TThostFtdcDateType;
    SettlementID: TThostFtdcSettlementIDType;
    IPAddress: TThostFtdcIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
    CmbType: TThostFtdcCmbTypeType;
    StatusMsg: TThostFtdcErrorMsgType;
  end;
  {$IF SizeOf(TThostFtdcSpdApplyField) <> 628}{$MESSAGE Error 'struct TThostFtdcSpdApplyField size mismatch: expect 628'}{$IFEND}

  PThostFtdcHedgeCfmField = ^TThostFtdcHedgeCfmField;
  TThostFtdcHedgeCfmField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
    UserID: TThostFtdcUserIDType;
    Volume: TThostFtdcVolumeType;
    Direction: TThostFtdcDirectionType;
    RequestID: TThostFtdcRequestIDType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    OrderRef: TThostFtdcOrderRefType;
    ActiveUserID: TThostFtdcUserIDType;
    BrokerOrderSeq: TThostFtdcSequenceNoType;
    OrderSysID: TThostFtdcOrderSysIDType;
    ApplyStatus: TThostFtdcApplyStatusType;
    SequenceNo: TThostFtdcSequenceNoType;
    DealVolume: TThostFtdcVolumeType;
    InsertDate: TThostFtdcDateType;
    InsertTime: TThostFtdcTimeType;
    CancelTime: TThostFtdcTimeType;
    ReqDate: TThostFtdcDateType;
    OrderLocalID: TThostFtdcOrderLocalIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    ExchangeInstID: TThostFtdcExchangeInstIDType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    OrderSubmitStatus: TThostFtdcOrderSubmitStatusType;
    NotifySequence: TThostFtdcSequenceNoType;
    TradingDay: TThostFtdcDateType;
    SettlementID: TThostFtdcSettlementIDType;
    StatusMsg: TThostFtdcErrorMsgType;
    IPAddress: TThostFtdcIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
  end;
  {$IF SizeOf(TThostFtdcHedgeCfmField) <> 560}{$MESSAGE Error 'struct TThostFtdcHedgeCfmField size mismatch: expect 560'}{$IFEND}

  PThostFtdcQrySpdApplyField = ^TThostFtdcQrySpdApplyField;
  TThostFtdcQrySpdApplyField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    OrderSysID: TThostFtdcOrderSysIDType;
    FirstLegInstrumentID: TThostFtdcExchangeInstIDType;
    SecondLegInstrumentID: TThostFtdcExchangeInstIDType;
  end;
  {$IF SizeOf(TThostFtdcQrySpdApplyField) <> 216}{$MESSAGE Error 'struct TThostFtdcQrySpdApplyField size mismatch: expect 216'}{$IFEND}

  PThostFtdcQryHedgeCfmField = ^TThostFtdcQryHedgeCfmField;
  TThostFtdcQryHedgeCfmField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    OrderSysID: TThostFtdcOrderSysIDType;
    InstrumentID: TThostFtdcInstrumentIDType;
  end;
  {$IF SizeOf(TThostFtdcQryHedgeCfmField) <> 135}{$MESSAGE Error 'struct TThostFtdcQryHedgeCfmField size mismatch: expect 135'}{$IFEND}

  PThostFtdcInputSpdApplyActionField = ^TThostFtdcInputSpdApplyActionField;
  TThostFtdcInputSpdApplyActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    OrderSysID: TThostFtdcOrderSysIDType;
    OrderRef: TThostFtdcOrderRefType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    RequestID: TThostFtdcRequestIDType;
    IPAddress: TThostFtdcIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
  end;
  {$IF SizeOf(TThostFtdcInputSpdApplyActionField) <> 152}{$MESSAGE Error 'struct TThostFtdcInputSpdApplyActionField size mismatch: expect 152'}{$IFEND}

  PThostFtdcInputHedgeCfmActionField = ^TThostFtdcInputHedgeCfmActionField;
  TThostFtdcInputHedgeCfmActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    UserID: TThostFtdcUserIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    OrderSysID: TThostFtdcOrderSysIDType;
    OrderRef: TThostFtdcOrderRefType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    RequestID: TThostFtdcRequestIDType;
    IPAddress: TThostFtdcIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
  end;
  {$IF SizeOf(TThostFtdcInputHedgeCfmActionField) <> 152}{$MESSAGE Error 'struct TThostFtdcInputHedgeCfmActionField size mismatch: expect 152'}{$IFEND}

  PThostFtdcSpdApplyActionField = ^TThostFtdcSpdApplyActionField;
  TThostFtdcSpdApplyActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ActionDate: TThostFtdcDateType;
    ActionTime: TThostFtdcTimeType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    OrderLocalID: TThostFtdcOrderLocalIDType;
    ActionLocalID: TThostFtdcOrderLocalIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    OrderActionStatus: TThostFtdcOrderActionStatusType;
    UserID: TThostFtdcUserIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    OrderSysID: TThostFtdcOrderSysIDType;
    RequestID: TThostFtdcRequestIDType;
    StatusMsg: TThostFtdcErrorMsgType;
    OrderRef: TThostFtdcOrderRefType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    IPAddress: TThostFtdcIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
  end;
  {$IF SizeOf(TThostFtdcSpdApplyActionField) <> 328}{$MESSAGE Error 'struct TThostFtdcSpdApplyActionField size mismatch: expect 328'}{$IFEND}

  PThostFtdcHedgeCfmActionField = ^TThostFtdcHedgeCfmActionField;
  TThostFtdcHedgeCfmActionField = record
    BrokerID: TThostFtdcBrokerIDType;
    InvestorID: TThostFtdcInvestorIDType;
    ActionDate: TThostFtdcDateType;
    ActionTime: TThostFtdcTimeType;
    TraderID: TThostFtdcTraderIDType;
    InstallID: TThostFtdcInstallIDType;
    OrderLocalID: TThostFtdcOrderLocalIDType;
    ActionLocalID: TThostFtdcOrderLocalIDType;
    ParticipantID: TThostFtdcParticipantIDType;
    ClientID: TThostFtdcClientIDType;
    OrderActionStatus: TThostFtdcOrderActionStatusType;
    UserID: TThostFtdcUserIDType;
    ExchangeID: TThostFtdcExchangeIDType;
    OrderSysID: TThostFtdcOrderSysIDType;
    RequestID: TThostFtdcRequestIDType;
    StatusMsg: TThostFtdcErrorMsgType;
    OrderRef: TThostFtdcOrderRefType;
    FrontID: TThostFtdcFrontIDType;
    SessionID: TThostFtdcSessionIDType;
    IPAddress: TThostFtdcIPAddressType;
    MacAddress: TThostFtdcMacAddressType;
  end;
  {$IF SizeOf(TThostFtdcHedgeCfmActionField) <> 328}{$MESSAGE Error 'struct TThostFtdcHedgeCfmActionField size mismatch: expect 328'}{$IFEND}

  PThostFtdcFrontInfoField = ^TThostFtdcFrontInfoField;
  TThostFtdcFrontInfoField = record
    FrontAddr: TThostFtdcAddressType;
    QryFreq: TThostFtdcQueryFreqType;
    FTDPkgFreq: TThostFtdcQueryFreqType;
  end;
  {$IF SizeOf(TThostFtdcFrontInfoField) <> 112}{$MESSAGE Error 'struct TThostFtdcFrontInfoField size mismatch: expect 112'}{$IFEND}


implementation

end.
