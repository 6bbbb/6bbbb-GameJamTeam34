extends Node
#---Coins
const CoinsPath = "user://Coins.txt";
var coins = 0 ;

func AddCoin(amount : int= 1):
	var TotalCoins = GetCoins() + amount;
	var file = FileAccess.open(CoinsPath,FileAccess.WRITE);
	file.store_string(str(TotalCoins));
	file.close();
	
func GetCoins() -> int:
	if not FileAccess.file_exists(CoinsPath):
		var file = FileAccess.open(CoinsPath,FileAccess.WRITE);
		file.store_string("0");
		file.close();
		return 0 ;
	var file = FileAccess.open(CoinsPath,FileAccess.READ);
	var result: String = file.get_as_text();
	file.close();
	return result.to_int();

#---Slippers
#{name , price , damage , speed , skin_path }
const BaseSlippersData = [
	{
		"ability": "water",
		"damage": 22.0,
		"name": "Water Slipper",
		"own": false,
		"price": 4.99,
		"skin_path": "res://images/skin3.png",
		"speed": 150.0
	},
	{
		"ability": "fire",
		"damage": 64.0,
		"name": "Fire Slipper",
		"own": false,
		"price": 19.99,
		"skin_path": "res://images/skin2.png",
		"speed": 250.0
	},
	{
		"ability": "glaxy",
		"damage": 20.0,
		"name": "Galaxy Slipper",
		"own": false,
		"price": 49.99,
		"skin_path": "res://images/skin1.png",
		"speed": 400.0
	},
	{
		"ability": "naizak ",
		"damage": 64.0,
		"name": "Naizak Slipper",
		"own": false,
		"price": 9999.99,
		"skin_path": "res://images/skin4.png",
		"speed": 800.0
	}
]
const SlippersPath = "user://Slippers.json";
#All slipers
var Slippers = GetSlippersData();
func GetSlippersData() :
	if not FileAccess.file_exists(SlippersPath):
		var file = FileAccess.open(SlippersPath , FileAccess.WRITE);
		file.store_string(JSON.stringify(BaseSlippersData));
		file.close();
		return BaseSlippersData;
		
	var slippers;
	var file = FileAccess.open(SlippersPath,FileAccess.READ);
	
	var text = file.get_as_text();
	file.close();
	#convert result to json
	slippers = JSON.parse_string(text);
	
	if slippers :
		print(slippers);
		return slippers;
	else:
		print ("Faild to load slippers data!")
		return null;

func GetAllSlippers():
	return GetSlippersData();
#current slipper
var SelectedSlipper = Slippers[0];

#buy slipper
func BuySlipper(index : int , reward : bool = false) -> bool:
	if not reward : 
		if Slippers[index]["price"] > GetCoins() :
			print("BuySlipper : no enough coins!")
			return false;
	
	Slippers[index]["own"] = true;
	var	price = str(Slippers[index]["price"]).to_int();
	var file = FileAccess.open(SlippersPath , FileAccess.WRITE);
	file.store_string(JSON.stringify(Slippers));
	file.close();
	AddCoin(-price)
	print("Buy operation has succeed!")
	return true;

func ChangeSelectedSlipper (index : int):
	SelectedSlipper = Slippers[index];

func hasSlipper(index:int)->bool:
	var resutl : bool = false;
	if GetAllSlippers()[index]["own"] == true :
		return true;
	
	return resutl; 
	
#---Daily Rewards
var GeneralDataPath = "user://GeneralData.json";
#return if Date 1 = Date 2
func isSameDate(Date1 : Dictionary , Date2 : Dictionary) ->bool:
	return Date1.year == Date2.year and Date1.month == Date2.month and Date1.day == Date2.day;

func PrepareGeneralData():
	var file = FileAccess.open(GeneralDataPath ,FileAccess.WRITE)
	var data = {
		"last login date" : Time.get_datetime_dict_from_system() , 
		"total logged in" : 0,
		"reward got?"	  : false,
		};
	var JSONtxt = JSON.stringify(data);
	file.store_string(JSONtxt);
	file.close();
	return 0;
	
func GetLoggedinDays()->int:
	var totalDays : int = 0;
	var file ;
	#first time
	if not FileAccess.file_exists(GeneralDataPath):
		PrepareGeneralData();
	file = FileAccess.open(GeneralDataPath,FileAccess.READ);
	var JSONtxt = file.get_as_text();
	file.close();
	var data = JSON.parse_string(JSONtxt);
	var lastLoginDate = data["last login date"];
	var totalLoggedIn = data["total logged in"];
	if not isSameDate(lastLoginDate , Time.get_datetime_dict_from_system()):
		data["last login date"] = Time.get_datetime_dict_from_system();
		data["total logged in"] += 1;
		data["reward got?"] = false;
		var newData = JSON.stringify(data);
		file = FileAccess.open(GeneralDataPath,FileAccess.WRITE);
		file.store_string(newData);
		file.close();
	totalDays =  data["total logged in"];
	
	return totalDays;

func isRewardGot()-> bool :
	if not FileAccess.file_exists(GeneralDataPath):
		PrepareGeneralData();
		return false;
	var file = FileAccess.open(GeneralDataPath,FileAccess.READ);
	var JSONtxt = file.get_as_text();
	file.close();
	var data = JSON.parse_string(JSONtxt);
	
	return data["reward got?"]

func GotReward():
	#read data
	var file = FileAccess.open(GeneralDataPath,FileAccess.READ);
	var JSONtxt = file.get_as_text();
	var data = JSON.parse_string(JSONtxt);
	file.close();
	#edit reward got to true
	file = FileAccess.open(GeneralDataPath,FileAccess.WRITE);
	data["reward got?"] = true;
	JSONtxt = JSON.stringify(data)
	file.store_string(JSONtxt);
	file.close();
	
	
	
