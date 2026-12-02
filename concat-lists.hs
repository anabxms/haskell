-- 1) Concatenar as listas
-- Função concat em Haskell:
-- concat :: [[a]] -> [a]
-- concat = foldr (++) []
my_concat :: [[a]] -> [a]
my_concat []       = []
my_concat (x : xs) = x ++ my_concat xs

-- 2) Encontrar os duplicados da lista concatenada
my_elem :: (Eq a) => a -> [a] -> Bool           -- Recebe uma variavel e uma lista e retorna True ou False
my_elem n []                   = False          -- Se tem a variavel e a lista está vazia, então não é igual
my_elem n (x : xs) | n == x    = True           -- Se a variável é igual ao elemento da lista, então retorna True 
                   | otherwise = my_elem n (xs) -- Se não, continua

-- 3) Remove os elementos duplicados
-- Mantém a primeira ocorrência de cada elemento: tira o resto da lista toda vez
-- que repete o elemento já visto, igual o nub de verdade.
my_nub :: (Eq a) => [a] -> [a]                  -- Recebe uma lista e retorna outra - semelhante a função nub
my_nub []       = []                            -- Se a lista for vazia, retorna vazia
my_nub (x : xs) = x : my_nub (semRepeticoes x xs) -- Guarda o elemento e tira as repetições dele do resto

semRepeticoes :: (Eq a) => a -> [a] -> [a]
semRepeticoes _ []                  = []
semRepeticoes n (x : xs) | n == x    = semRepeticoes n xs      -- repetição do elemento n: descarta
                          | otherwise = x : semRepeticoes n xs -- diferente: mantém

-- 4) Concatenar e remover
remove :: (Eq a) => [[a]] -> [a]
remove [] = []
remove x  = my_nub (my_concat x)
