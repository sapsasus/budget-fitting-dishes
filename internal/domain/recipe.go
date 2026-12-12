package domain

import "time"

// Example — модель исходного учебного шаблона.
// Временно сохраняем, пока repository, service
// и HTTP handlers используют ListExamples.
type Example struct {
	ID    int64  `json:"id"`
	Title string `json:"title"`
}

type Region struct {
	ID    int64  `json:"id"`
	Title string `json:"title"`
}

type Category struct {
	ID          int64   `json:"id"`
	Title       string  `json:"title"`
	Description *string `json:"description"`
}

type Account struct {
	ID        int64     `json:"id"`
	FullName  string    `json:"full_name"`
	CreatedAt time.Time `json:"created_at"`
}

type Ingredient struct {
	ID          int64   `json:"id"`
	Title       string  `json:"title"`
	Description *string `json:"description"`
}

type Recipe struct {
	ID          int64   `json:"id"`
	Title       string  `json:"title"`
	Description *string `json:"description"`
	CategoryID  int64   `json:"category_id"`
	AuthorID    int64   `json:"author_id"`
	Price       *int64  `json:"price"`
}

type RecipeIngredient struct {
	ID           int64 `json:"id"`
	RecipeID     int64 `json:"recipe_id"`
	IngredientID int64 `json:"ingredient_id"`
	Amount       int64 `json:"amount"`
}

type Price struct {
	ID           int64 `json:"id"`
	RegionID     int64 `json:"region_id"`
	IngredientID int64 `json:"ingredient_id"`
	Price        int64 `json:"price"`
	Amount       int64 `json:"amount"`
}

type Rating struct {
	ID        int64 `json:"id"`
	RecipeID  int64 `json:"recipe_id"`
	AccountID int64 `json:"account_id"`
	Rating    int64 `json:"rating"`
}