package internal

import (
	"time"

	"gorm.io/datatypes"
	"gorm.io/gorm"
)

type Asic struct {
	gorm.Model

	ClientId      int
	AsicType      AsicType      `gorm:"type:int;default:0"`
	CryptType     CryptType     `gorm:"type:int;default:0"`
	AlgorithmType AlgorithmType `gorm:"type:int;default:0"`

	Name             string
	IpAddress        string
	HostName         string
	Username         string
	Password         string
	Status           string
	DefaultRate      float64
	Measure          MeasureType `gorm:"type:int;default:0"`
	MinerName        string
	FullRate         float64
	StopUpdate       bool
	ResumeUpdateDate time.Time

	Farm         Farm
	Pool         Pool
	LastAsicInfo AsicInfo
}

type Pool struct {
	gorm.Model
	Status   string
	Address  string
	Username string

	Asics []Asic
}

type AsicInfo struct {
	gorm.Model
	MinerName string
	HostName  string
	FullRate  float64
	JsonData  datatypes.JSON

	Asic *Asic
	Pool Pool
}

type ChainInfo struct {
	gorm.Model
	Temperature  float64
	Frequency    float64
	Rate         float64
	Measure      MeasureType `gorm:"type:int;default:0"`
	AllChips     int
	WrongChips   int
	WorkingChips int

	Asic Asic
}

type FanInfo struct {
	gorm.Model
	Name  string
	Speed float64

	Asic Asic
}

type AsicTypeRate struct {
	gorm.Model
	AsicType    AsicType
	DefaultRate float64
	Measure     MeasureType `gorm:"type:int;default:0"`
}

type Farm struct {
	gorm.Model
	Name string
}
