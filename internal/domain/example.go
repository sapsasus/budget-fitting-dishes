package domain

// Example — учебная модель. Замените/дополните её своими сущностями:
type Ing_list struct {
	ID        int64 `json:"id"`
	Recipe_id int64 `json:"recipe_id"`
	Ing_id    int64 `json:"ing_id"`
	Amount    int64 `json:"amount"`
}
type Ingredients struct {
	ID    int64  `json:"id"`
	Title string `json:"title"`
	About string `json:"about"`
}
type Recipe struct {
	ID          int64  `json:"id"`
	Title       string `json:"title"`
	About       string `json:"about"`
	Category_id int64  `json:"category"`
	Price       int64  `json:"price"`
	Author_id   int64  `json:"author"`
}
type Prices struct {
	ID            int64  `json:"id"`
	Reg_id        int64  `json:"reg_id"`
	Ingredient_id string `json:"ing_id"`
	Price         int64  `json:"price"`
	Amount        int64  `json:"amount"`
}
type Region struct {
	ID    int64  `json:"id"`
	Title string `json:"title"`
}
type Category struct {
	ID    int64  `json:"id"`
	Title string `json:"title"`
	Desc  int64  `json:"desc"`
}
type Accounts struct {
	ID         int64  `json:"id"`
	Full_name  string `json:"full_name"`
	Created_at string `json:"created_at"`
}
type Ratings struct {
	ID         int64 `json:"id"`
	Recipe_id  int64 `json:"recipe_id"`
	Account_id int64 `json:"account_id"`
	Rating     int64 `json:"rating"`
}

// TODO: добавьте структуры для таблиц своей предметной области.
