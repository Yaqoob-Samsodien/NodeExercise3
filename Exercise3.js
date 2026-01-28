import express from 'express'
import mysql from 'mysql2/promise'

const app = express()
app.use(express.json())

const pool = mysql.createPool({
    user: 'root',
    host: 'localhost',
    database: 'shopleft_database',
    password: 'Yaqoob_sams1'
})
//get functions 
const getUserDb = async () => {
    let [data] = await pool.query('SELECT * FROM user;')
    return data
}

const getProductsDb = async () => {
    let [data1] = await pool.query('SELECT * FROM products;')
    return data1
}


//get routes 
app.get('/user', async (req, res) => {
    res.json({ info: await getUserDb() })
})

app.get('/products', async (req, res) => {
    res.json({ info: await getProductsDb() })
})

//delete function
const deleteProductsDb = async (product_code) => {
    await pool.query('DELETE FROM `shopleft_database`.`products` WHERE (`product_code` = ?);', [product_code])
}

//delete route
app.delete('/products', async (req, res) => {
    await deleteProductsDb(req.body.product_code);
    res.json({ message: 'Product deleted' });
})

//post function
const postProductsDb = async (product_code, product_name, product_price, product_quantity) => {
   await pool.query('INSERT INTO `products` (`product_code`, `product_name`, `product_price`, `product_quantity`) VALUES (?, ?, ?, ?);',[product_code, product_name, product_price, product_quantity])
}

//post route 
app.post('/products', async (req, res) => {
    console.log(req.body);
    let { product_code, product_name, product_price, product_quantity } = req.body
    await postProductsDb(product_code, product_name, product_price, product_quantity)
    res.json({ info: 'added product' })
})

//pach function 
const patchProductsDb = async(product_code, product_name, product_price, product_quantity) => {
    await pool.query('UPDATE `products` SET `product_name` = COALESCE(?, product_name), `product_price` = COALESCE(?, product_price), `product_quantity` = COALESCE(?, product_quantity) WHERE `product_code` = ?', [product_name, product_price, product_quantity, product_code])
};

//patch route 
app.patch('/products', async(req,res)=>{
    let{product_code, product_name, product_price, product_quantity}=req.body;
    await patchProductsDb(product_code, product_name, product_price, product_quantity);
    res.json({message:'Product updated'})
})

//hosts server 
app.listen(5051, () => {
    console.log('http://localhost:5051');

})