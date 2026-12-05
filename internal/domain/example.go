package domain

// Example — учебная модель. Замените/дополните её своими сущностями:
type Example struct {
	ID    int64  `json:"id"`
	Title string `json:"title"`
}
type ing_list struct {
	ID        int64 `json:"id"`
	Recipe_id int64 `json:"recipe_id"`
	Ing_id    int64 `json:"ing_id"`
}
type ingredients struct {
	ID    int64  `json:"id"`
	Title string `json:"title"`
	About string `json:"about"`
}
type recipe struct {
	ID       int64  `json:"id"`
	Title    string `json:"title"`
	About    string `json:"about"`
	Category int64  `json:"category"`
	Author   int64  `json:"author"`
}
type prices struct {
	ID         int64  `json:"id"`
	Reg_id     int64  `json:"reg_id"`
	Ingredient string `json:"ing"`
	Price      int64  `json:"price"`
	Amount     int64  `json:"amount"`
}

// TODO: добавьте структуры для таблиц своей предметной области.
