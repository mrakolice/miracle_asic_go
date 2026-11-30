package main

type AsicRate int

const (
	AsicRateUndefined AsicRate = iota
	AsicRateS9
	AsicRateL3PLUS
	AsicRateDR100
	AsicRateA4PLUS
	AsicRateL21
	AsicRateD3
)

type CryptType int

const (
	CryptTypeUndefined CryptType = iota

	CryptTypeBitcoin  = 1
	CryptTypeLitecoin = 2
	CryptTypeDash     = 3
)

type AlgorithmType int

const (
	AlgorithmTypeUndefined AlgorithmType = iota

	AlgorithmTypeSha256 = 1
	AlgorithmTypeSCrypt = 2
	AlgorithmTypeX11    = 3
)

type MeasureType int

const (
	MeasureTypeMhs = iota
	MeasureTypeGhs
	MeasureTypeThs
)

type ErrorLevel int

const (
	ErrorLevelWarn ErrorLevel = iota + 1
	ErrorLevelError
)

type ErrorStatus int

const (
	ErrorStatusOpen = iota + 1
	ErrorStatusPending
	ErrorStatusNotShow
	ErrorStatusClosed
)
