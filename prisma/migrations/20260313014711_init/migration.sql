-- CreateTable
CREATE TABLE "Food" (
    "id" TEXT NOT NULL PRIMARY KEY,
    "jenis" TEXT NOT NULL,
    "nama" TEXT NOT NULL,
    "air" INTEGER NOT NULL,
    "energi" INTEGER NOT NULL,
    "protein" INTEGER NOT NULL,
    "lemak" INTEGER NOT NULL,
    "karbohidrat" INTEGER NOT NULL,
    "serat" INTEGER NOT NULL,
    "abu" INTEGER NOT NULL,
    "kalsium" INTEGER NOT NULL,
    "fosfor" INTEGER NOT NULL,
    "besi" INTEGER NOT NULL,
    "natrium" INTEGER NOT NULL,
    "kalium" INTEGER NOT NULL,
    "tembaga" INTEGER NOT NULL,
    "seng" INTEGER NOT NULL,
    "retinol" INTEGER NOT NULL,
    "b_kar" INTEGER NOT NULL,
    "kar_total" INTEGER NOT NULL,
    "thiamin" INTEGER NOT NULL,
    "ribovlavin" INTEGER NOT NULL,
    "niasin" INTEGER NOT NULL,
    "vit_c" INTEGER NOT NULL,
    "takaran" INTEGER NOT NULL,
    "sumber" INTEGER NOT NULL,
    "createdAt" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "UpdatedAt" DATETIME NOT NULL
);

-- CreateTable
CREATE TABLE "User" (
    "id" TEXT NOT NULL PRIMARY KEY,
    "email" TEXT NOT NULL,
    "createdAt" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "UpdatedAt" DATETIME NOT NULL
);

-- CreateTable
CREATE TABLE "Meal" (
    "id" TEXT NOT NULL PRIMARY KEY,
    "type" TEXT NOT NULL,
    "createdAt" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "UpdatedAt" DATETIME NOT NULL,
    "userId" TEXT NOT NULL,
    "foodId" TEXT NOT NULL,
    CONSTRAINT "Meal_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User" ("id") ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT "Meal_foodId_fkey" FOREIGN KEY ("foodId") REFERENCES "Food" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

-- CreateIndex
CREATE UNIQUE INDEX "User_email_key" ON "User"("email");
