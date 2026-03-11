# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: 'Star Wars' }, { name: 'Lord of the Rings' }])
#   Character.create(name: 'Luke', movie: movies.first)
State.create(description: "Rondonia")
City.create(description: "Porto Velho", state_id: 1)
City.create(description: "Alta Floresta d'Oeste", state_id: 1)
City.create(description: "Alto Alegre do Parecis", state_id: 1)
City.create(description: "Alto Paraiso", state_id: 1)
City.create(description: "Alvorada d'Oeste", state_id: 1)
City.create(description: "Ariquemes", state_id: 1)
City.create(description: "Buritis", state_id: 1)
City.create(description: "Cabixi", state_id: 1)
City.create(description: "Cacaulandia", state_id: 1)
City.create(description: "Cacoal", state_id: 1)
City.create(description: "Campo Novo de Rondonia", state_id: 1)
City.create(description: "Candeias do Jamari", state_id: 1)
City.create(description: "Castanheiras", state_id: 1)
City.create(description: "Cerejeiras", state_id: 1)
City.create(description: "Chupinguaia", state_id: 1)
City.create(description: "Colorado do Oeste", state_id: 1)
City.create(description: "Corumbiara", state_id: 1)
City.create(description: "Costa Marques", state_id: 1)
City.create(description: "Cujubim", state_id: 1)
City.create(description: "Espigao d'Oeste", state_id: 1)
City.create(description: "Governador Jorge Teixeira", state_id: 1)
City.create(description: "Guajara-Mirim", state_id: 1)
City.create(description: "Jamari", state_id: 1)
City.create(description: "Jaru", state_id: 1)
City.create(description: "Ji-Parana", state_id: 1)
City.create(description: "Machadinho d'Oeste", state_id: 1)
City.create(description: "Ministro Andreazza", state_id: 1)
City.create(description: "Mirante da Serra", state_id: 1)
City.create(description: "Monte Negro", state_id: 1)
City.create(description: "Nova Brasilandia d'Oeste", state_id: 1)
City.create(description: "Nova Mamore", state_id: 1)
City.create(description: "Nova Uniao", state_id: 1)
City.create(description: "Novo Horizonte do Oeste", state_id: 1)
City.create(description: "Ouro Preto do Oeste", state_id: 1)
City.create(description: "Parecis", state_id: 1)
City.create(description: "Pimenta Bueno", state_id: 1)
City.create(description: "Pimenteiras do Oeste", state_id: 1)
City.create(description: "Presidente Medici", state_id: 1)
City.create(description: "Primavera de Rondonia", state_id: 1)
City.create(description: "Rio Crespo", state_id: 1)
City.create(description: "Rolim de Moura", state_id: 1)
City.create(description: "Santa Luzia d'Oeste", state_id: 1)
City.create(description: "Sao Felipe d'Oeste", state_id: 1)
City.create(description: "Sao Francisco do Guapore", state_id: 1)
City.create(description: "Sao Miguel do Guapore", state_id: 1)
City.create(description: "Seringueiras", state_id: 1)
City.create(description: "Teixeiropolis", state_id: 1)
City.create(description: "Theobroma", state_id: 1)
City.create(description: "Urupa", state_id: 1)
City.create(description: "Vale do Anari", state_id: 1)
City.create(description: "Vale do Paraiso", state_id: 1)
City.create(description: "Vilhena", state_id: 1)


TypeUser.create(description: "Administrador")
TypeUser.create(description: "Diretor(a)")
TypeUser.create(description: "Consultor(a)")

Category.create(description: "ÓLEOS ESSENCIAIS INDIVIDUAIS")
Category.create(description: "Cuidados Personalizados")
Category.create(description: "Cuidados Personalizados MKMen")
Category.create(description: "Cuidados da Pele Com Tendencia à Acne")
Category.create(description: "Cuidados com o Corpo")
#
Category.create(description: "ÓLEOS ESSENCIAIS INDIVIDUAIS")
Category.create(description: "Pés")
Category.create(description: "Linha Solar")
Category.create(description: "Bases & Mascaras para Cilios")
Category.create(description: "CC Cream")
Category.create(description: "Corretivo ")
Category.create(description: "Brilho para os Lábios")
Category.create(description: "Batom")
Category.create(description: "Lápis ")

Category.create(description: "Blush Mineral")
Category.create(description: "Delineador")
Category.create(description: "Pó ")

Category.create(description: "Sobrancelha")
Category.create(description: "Sombra")
Category.create(description: "Paleta ")
Category.create(description: "Fragancias")



oleos_individual = [['Arborvitae - Arborvitae', 173.00 ], ['Basil - Manjericão', 200.00], ['Bergamot - Bergamota', 199.00],
                 ['Black Pepper - Pimenta Preta', 171,00],
                 ['Cardamom - Cardamomo', 204,00],
                 ['Cassia - Canela Cássia', 131,00], ['Cedarwood - Cedro', 88,00],
                 ['Cilantro - Coentro', 205,00], ['Clary Sage - Sálvia Esclareia', 289,00], ['Clove - Cravo', 105,00],['Copaiba - Copaíba', 240,00],
                 ['Coriander - Coentro (Sementes)', 167,00],['Cypress - Cipreste', 123,00],['Douglas Fir - Abeto de Douglas', 152.00],['Eucalyptus - Eucalipto', 109.00],
                 ['Fennel (Sweet) - Erva-doce', 100,00],['Frankincense - Olíbano', 465,00],['Geranium - Gerânio', 221,00],
                 ['Ginger - Gengibre', 216.00],['Grapefruit - Toranja', 125.00],
                 ['Hawaiian Sandalwood - Sândalo Havaiano', 495.00],['Helichrysum - Sempre-viva', 580,00],['Juniper Berry - Zimbro', 144,00],
                 ['Lavender - Lavanda', 153,00],
                 ['Lemon - Limão Siciliano', 75,00],
                 ['Lemongrass - Capim-limão', 73,00], ['Lime - Limão', 103,00],
                 ['Marjoram - Manjerona', 152,00], ['Melaleuca - Tea Tree', 139,00], ['Myrrh - Mirra', 495,00],['Oregano - Orégano', 160,00],
                 ['Patchouli - Patchouli', 215,00],['Peppermint - Hortelã-pimenta', 144,00],['Petitgrain - Petitgrain', 167.00],['Roman Chamomile - Camomila Romana', 352.00],
                 ['Rosemary - Alecrim', 108,00],['Siberian Fir - Pinheiro Siberiano', 125,00],['Spearmint - Hortelã-verde', 195,00],
                 ['Spikenard - Nardo', 393.00],['Tangerine - Tangerina', 108.00],
                 ['Thyme - Tomilho', 215.00],['Vetiver - Vetiver', 333,00],['Wild Orange - Laranja Selvagem', 79,00],['Wintergreen - Wintergreen', 131,00],
                 ['Ylang Ylang - Ylang Ylang', 252,00]]
oleos_individual.each do |produto|
  Product.create(name: produto[0], price: produto[1], category_id: 1)
end


# cuidadospersonalizados = [['	Kit Lábios de Seda karité aroma de chá branco & citrus', 79.00], ['Bálsamo para os lábios karité aroma de chá branco & citrus	', 41.00],
#                           ['Esfoliante para os lábios karité aroma de chá branco & citrus', 41.00],
#                           ['Bálsamo para os Lábios Satin Lips®', 42.00],
#                           ['Loção Antibrilho e Oleosidade', 29.00], ['Lenços de Papel Antibrilho da Pele, 75 Lenços', 29.00],
#                           ['Hidratante Noturno Extra Emoliente', 58.00],
#                           ['Gel de Limpeza Botanical Effects®', 39.90],
#                           ['Esfoliante Revigorante Botanical Effects®', 39.90],
#                           ['Tônico Refrescante Botanical Effects®', 59.90], ['	Gel Hidratante Botanical Effects®', 45.90],
#                           ['Hidratante FPS 30 Botanical Effects®', 45.90],

#                           ['	Spray Fixador de Maquiagem Mary Kay®', 120.00],
#                           ['Primer Facial Fixador de Maquiagem FPS 15', 72.00],
#                           ['	Demaquilante para Área dos Olhos', 59.90], ['	Eye Primer Fixador de Sombra', 45.90]]
# cuidadospersonalizados.each do |produto|
#   Product.create(name: produto[0], price: produto[1], category_id: 2)
# end


# cuidadospersonalizadosmkmen = [['	Sistema de Cuidados MKMen®', 159.00], ['	Gel de Limpeza MKMen®', 49.90], ['Loção Hidratante Intensiva FPS30 MKMen®', 49.00],
#                                ['Espuma de Barbear MKMen®', 69.00],
#                                ['Gel Refrescante Pós Barba MKMen®', 47.00],
#                                ['	Creme Intensivo para a Área dos Olhos MK Men®', 60.00]]
# cuidadospersonalizadosmkmen.each do |produto|
#   Product.create(name: produto[0], price: produto[1], category_id: 3)
# end


# cuidadosacne = [['	Kit Anti-Acne Clear Proof™', 239.90], ['	Gel de Limpeza para Pele com Tendência à Acne Clear Proof™', 64.90], ['Gel de Limpeza para Pele com Tendência à Acne Clear Proof™', 64.90],
#                 ['	Hidratante sem Óleo para Pele Com Tendência à Acne Clear Proof®', 64.90],
#                 ['	Hidratante sem Óleo para Pele Com Tendência à Acne Clear Proof®', 64.90],
#                 ['Tônico para Pele com Tendência à Acne Clear Proof®', 64.90],
#                 ['Loção Purificante para Pele com Tendência à Acne Clear Proof®', 109.90],
#                 ['	Creme Secativo para Pele com Tendência à Acne Clear Proof®', 69.90],
#                 ['Máscara Detox Clear Proof®', 79.90]]
# cuidadosacne.each do |produto|
#   Product.create(name: produto[0], price: produto[1], category_id: 4)
# end


# cuidadoscorpo = [['Kit Satin Body Karité Essência de Chá Branco & Citrus', 129.00], ['Gel de Limpeza Corporal Karité Essência de Chá Branco & Citrus		', 46.00],
#                  ['Esfoliante Revitalizante Karité Essência de Chá Branco & Citrus', 54.00],
#                  ['Loção Hidratante Desodorante Corporal Karité Essência de Chá Branco & Citrus', 46.00],
#                  ['Kit Satin Body™', 129.00], ['	Gel para o Corpo 2 em 1 Satin Body™', 42.00],
#                  ['	Creme Esfoliante Satin Body™,', 54.00],
#                  ['	Loção Hidratante Satin Body™', 46.00]]
# cuidadoscorpo.each do |produto|
#   Product.create(name: produto[0], price: produto[1], category_id: 5)
# end


# cuidadomao = [['Satin Hands® Deo hidratante para as mãos essência de chá branco & citrus', 39.00], ['Satin Hands® Kit Mãos de Seda essência chá branco & citrus	', 139.90],
#               ['Kit Mãos de Seda Pêssego', 149.00]]

# cuidadomao.each do |produto|
#   Product.create(name: produto[0], price: produto[1], category_id: 6)
# end


# cuidadopes = [['Loção Energizante para os Pés e Pernas Mint Bliss', 54.00]]

# cuidadopes.each do |produto|
#   Product.create(name: produto[0], price: produto[1], category_id: 7)
# end


# linhasolar = [['Protetor Solar FPS 30 Mary Kay®', 62.90], ['Protetor Solar para os Lábios FPS 15	', 34.00],
#               ['Kit Mãos de Seda Pêssego', 149.00]]

# linhasolar.each do |produto|
#   Product.create(name: produto[0], price: produto[1], category_id: 8)
# end


# maquiagem = [['Máscara para Cílios Lash Intensity', 69.90], ['Ultimate Máscara para Cílios Preto	', 59.90],
#              ['Máscara Alongadora para Cílios Lash Love Preto', 59.90], ['Máscara para Cílios Lash Love Preto', 59.90],
#              ['Máscara para Cílios Lash Love à Prova D água Preto', 59.90],

#              ['Base Creme Efeito Pó - Ivory 1', 64.00], ['Base Creme Efeito Pó - Ivory 4', 64.00],
#              ['Base Creme Efeito Pó - Beige 5', 64.00], ['Base Creme Efeito Pó - Bronze 1', 64.00],
#              ['Base Creme Efeito Pó - Bronze 3', 64.00],

#              ['Base de Cobertura Média - Beige 400', 53.00], ['Base de Cobertura Média - Beige 402', 53.00],

#              ['Base em Pó Mineral - Ivory 1	', 69.00], ['Base em Pó Mineral - Ivory 2', 69.00],
#              ['Base em Pó Mineral - Beige 1', 69.00], ['Base em Pó Mineral - Beige 2', 69.00],
#              ['Base em Pó Mineral - Bronze 1', 69.00],
#              ['Base em Pó Mineral - Bronze 2	', 69.00],


#              ['Base Creme Efeito Pó - Ivory 1', 64.00], ['Base Creme Efeito Pó - Ivory 4', 64.00],
#              ['Base Creme Efeito Pó - Beige 5', 64.00], ['Base Creme Efeito Pó - Bronze 1', 64.00],
#              ['Base Creme Efeito Pó - Bronze 3', 64.00],


#              ['Base Líquida TimeWise® Acabamento Matte - Ivory 3', 64.00], ['Base Líquida TimeWise® Acabamento Matte - Ivory 5', 64.00],
#              ['Base Líquida TimeWise® Acabamento Matte - Ivory 6', 64.00], ['Base Líquida TimeWise® Acabamento Matte - Ivory 7', 64.00],

#              ['Base Líquida TimeWise® Acabamento Matte - Beige 1', 64.00], ['Base Líquida TimeWise® Acabamento Matte - Beige 2', 64.00],
#              ['Base Líquida TimeWise® Acabamento Matte - Beige 3', 64.00],
#              ['Base Líquida TimeWise® Acabamento Matte - Beige 4', 64.00],

#              ['Base Líquida TimeWise® Acabamento Matte - Beige 5', 64.00],
#              ['Base Líquida TimeWise® Acabamento Matte - Beige 6', 64.00],
#              ['Base Líquida TimeWise® Acabamento Matte - Beige 7', 64.00],
#              ['Base Líquida TimeWise® Acabamento Matte - Beige 8', 64.00],

#              ['Base Líquida TimeWise® Acabamento Matte - Bronze 1', 64.00],
#              ['Base Líquida TimeWise® Acabamento Matte - Bronze 2', 64.00],
#              ['Base Líquida TimeWise® Acabamento Matte - Bronze 4', 64.00],
#              ['Base Líquida TimeWise® Acabamento Matte - Bronze 5', 64.00],
#              ['Base Líquida TimeWise® Acabamento Matte - Bronze 7', 64.00],

#              ['Base Líquida TimeWise® Acabamento Luminoso - Ivory 3', 64.00],
#              ['Base Líquida TimeWise® Acabamento Luminoso - Ivory 5', 64.00],

#              ['Base Líquida TimeWise® Acabamento Luminoso - Beige 2', 64.00],
#              ['Base Líquida TimeWise® Acabamento Luminoso - Beige 4', 64.00],
#              ['Base Líquida TimeWise® Acabamento Luminoso - Beige 5', 64.00],
#              ['Base Líquida TimeWise® Acabamento Luminoso - Beige 6', 64.00],
#              ['Base Líquida TimeWise® Acabamento Luminoso - Beige 7', 64.00],

#              ['Base Líquida TimeWise® Acabamento Luminoso - Bronze 2', 64.00],
#              ['Base Líquida TimeWise® Acabamento Luminoso - Bronze 4', 64.00],

#              ['Base Líquida Matte Mary Kay At Play® - Very Light', 49.90],
#              ['Base Líquida Matte Mary Kay At Play® - Light to Medium', 49.90],
#              ['Base Líquida Matte Mary Kay At Play® - Medium', 49.90],
#              ['Base Líquida Matte Mary Kay At Play® - Medium to Deep', 49.90],
#              ['Base Líquida Matte Mary Kay At Play® - Deep Tan', 49.90],
#              ['	Base Líquida Matte Mary Kay At Play® - Deep', 49.90]]


# maquiagem.each do |produto|
#   Product.create(name: produto[0], price: produto[1], category_id: 9)
# end


# ccream = [['CC Cream Hidratante Tonalizante Multibenefício FPS 15 - Very Light', 64.00], ['CC Cream Hidratante Tonalizante Multibenefício FPS 15 - Light to Medium	', 64.00],
#           ['	CC Cream Hidratante Tonalizante Multibenefício FPS 15 - Medium to Deep', 64.00], ['	CC Cream Hidratante Tonalizante Multibenefício FPS 15 - Deep', 64.00]]

# ccream.each do |produto|
#   Product.create(name: produto[0], price: produto[1], category_id: 10)
# end


# corretivo = [['Corretivo Perfecting Concealer Mary Kay® - Pêssego', 59.90], ['Corretivo Perfecting Concealer Mary Kay® - Pêssego	', 59.90],
#              ['Corretivo Perfecting Concealer Mary Kay® - Light Ivory', 59.90],
#              ['Corretivo Perfecting Concealer Mary Kay® - Deep Ivory', 59.90],

#              ['Corretivo Perfecting Concealer Mary Kay® - Light Beige', 59.90],
#              ['Corretivo Perfecting Concealer Mary Kay® - Deep Beige', 59.90],
#              ['Corretivo Perfecting Concealer Mary Kay® - Light Bronze', 59.90],
#              ['Corretivo Perfecting Concealer Mary Kay® - Deep Bronze', 59.90],
#              ['Corretivo Yellow', 41.00]]

# corretivo.each do |produto|
#   Product.create(name: produto[0], price: produto[1], category_id: 11)
# end

# brilho = [['Brilho para os Lábios NouriShine Plus® - Au Naturel', 39.90], ['Brilho para os Lábios NouriShine Plus® - Pink Diamonds', 39.90],
#           ['	Brilho para os Lábios NouriShine Plus® - Pink Luster	', 39.90]]

# brilho.each do |produto|
#   Product.create(name: produto[0], price: produto[1], category_id: 12)
# end

# batomgel = [['	Batom Gel Semi Matte Mary Kay® - Always Apricot', 39.90], ['Batom Gel Semi Matte Mary Kay® - Bashful You', 39.90],
#             ['Batom Gel Semi Matte Mary Kay® - Crushed Berry', 39.90], ['	Batom Gel Semi Matte Mary Kay® - Mauve Moment', 39.90],
#             ['Batom Gel Semi Matte Mary Kay®- Midnight Red', 39.90],
#             ['Batom Gel Semi Matte Mary Kay® - Poppy Please', 39.90],
#             ['	Batom Gel Semi Matte Mary Kay® - Powerful Pink', 39.90],
#             ['Batom Gel Semi Matte Mary Kay® - Rich Truffle', 39.90]]

# batomgel.each do |produto|
#   Product.create(name: produto[0], price: produto[1], category_id: 13)
# end

# batomate = [['Batom Matte Mary Kay® - Nude Passione', 49.90], ['	Batom Matte Mary Kay® - Favorito Nude', 49.90],
#             ['	Batom Matte Mary Kay® - Bellissimo Nude', 49.90], ['Batom Matte Mary Kay® - Dolce Pink', 49.90],
#             ['Batom Matte Mary Kay® - Fiore Rose', 49.90],
#             ['	Batom Matte Mary Kay® - Grazie, Violet', 49.90],
#             ['Batom Matte Mary Kay® - Orange Mio', 49.90],
#             ['	Batom Matte Mary Kay® - Orchid Allegro', 49.90],
#             ['Batom Matte Mary Kay® - Paparazzi Pink', 49.90],
#             ['Batom Matte Mary Kay® - Puro Mirtillo', 49.90],
#             ['Batom Matte Mary Kay® - Red Amore', 49.90],
#             ['	Batom Matte Mary Kay® - Roma Red', 49.90], ['Batom Matte Mary Kay® - Tutti Pink', 49.90],
#             ['Batom Matte Mary Kay® - Edição Especial - Baccio Nude', 49.90], ['Batom Matte Mary Kay® - Edição Especial - Perfetto Nude', 49.90]]

# batomate.each do |produto|
#   Product.create(name: produto[0], price: produto[1], category_id: 13)
# end
# batomliquido = [['	Batom Líquido Matte Metálico Mary Kay At Play® - Petal to the Metal', 37.00], ['	Batom Líquido Matte Metálico Mary Kay At Play®- Champagne Metal', 37.00],
#                 ['Batom Líquido Matte Metálico Mary Kay At Play®- Hot Pink Platinum', 37.00], ['	Batom Líquido Matte Metálico Mary Kay At Play®- Sunkissed Copper', 37.00],
#                 ['	Batom Líquido Matte Metálico Mary Kay At Play®- Strawberry Steel	', 37.00],
#                 ['	Batom Líquido Matte Mary Kay AT PLAY® - Berry Strong', 37.00],
#                 ['Batom Líquido Matte Mary Kay AT PLAY® - Feeling Shy', 37.00],
#                 ['Batom Líquido Matte Mary Kay AT PLAY® - Pink Me Up', 37.00],
#                 ['Batom Líquido Matte Mary Kay AT PLAY® - Pink it Over ', 37.00],
#                 ['Batom Líquido Matte Mary Kay AT PLAY® - Red Alert', 37.00],
#                 ['Batom Líquido Matte Mary Kay AT PLAY® - Taupe That ', 37.00],
#                 ['	Batom Líquido Matte Mary Kay AT PLAY® - Vivid Violet', 37.00], ['Batom Matte Mary Kay® - Tutti Pink', 37.00]]

# batomliquido.each do |produto|
#   Product.create(name: produto[0], price: produto[1], category_id: 13)
# end


# lapis = [['	Lápis Retrátil para os Lábios - Deep Nude', 37.90], ['Lápis Retrátil para os Lábios - Medium Nude', 37.90],
#          ['Lápis Retrátil para os Lábios - Rose', 37.90],
#          ['Lápis Retrátil para os Olhos Black', 39.90], ['	Lápis Retrátil para os Olhos Deep Brown', 39.90]]

# lapis.each do |produto|
#   Product.create(name: produto[0], price: produto[1], category_id: 14)
# end

# blushmineral = [['	Blush Mineral - Cherry Blossom', 39.90], ['	Blush Mineral - Cinnamon Stick', 39.90],
#                 ['	Blush Mineral - Citrus Bloom', 39.90], ['	Blush Mineral - Golden Copper', 39.90],
#                 ['	Blush Mineral - Shy Blush', 39.90],
#                 ['Blush Mineral - Sparkling Cider', 39.90],
#                 ['Blush Mineral - Strawberry Cream', 39.90],
#                 ['Blush Mineral - Sunny Spice', 39.90]]

# blushmineral.each do |produto|
#   Product.create(name: produto[0], price: produto[1], category_id: 15)
# end

# delineador = [['Delineador Líquido em Caneta', 59.90], ['	Delineador em Gel para os Olhos - Black', 64.00]]

# delineador.each do |produto|
#   Product.create(name: produto[0], price: produto[1], category_id: 16)
# end

# po = [['Pó Iluminador', 49.90], ['Pó Bronzeador - Light Medium', 49.90],
#       ['Pó Bronzeador - Medium Dark', 49.90], ['Pó Mineral Compacto - Ivory 2', 49.90],
#       ['Pó Mineral Compacto - Beige 1', 49.90],
#       ['	Pó Mineral Compacto - Beige 2', 49.90],
#       ['	Pó Mineral Compacto - Bronze 1', 49.90],
#       ['Pó Mineral Compacto - Bronze 2', 49.90],
#       ['Pó Solto Translúcido', 49.90]]

# po.each do |produto|
#   Product.create(name: produto[0], price: produto[1], category_id: 17)
# end

# sobrancelha = [['Gel para Sobrancelhas', 43.90], ['	Lápis Delineador para Sobrancelhas Classic Blonde	', 39.00],
#                ['Lápis Delineador para Sobrancelhas Brunette', 39.00]]

# sobrancelha.each do |produto|
#   Product.create(name: produto[0], price: produto[1], category_id: 18)
# end


# sombraa = [['Sombra ChromaFusion Mary Kay - Matte - Merlot', 25.90], ['Sombra ChromaFusion Mary Kay - Matte - Blossom', 25.90],
#            ['Sombra ChromaFusion Mary Kay - Matte - Onyx', 25.90], ['Sombra ChromaFusion Mary Kay - Matte - Cashmere Haze2', 25.90],
#            ['Sombra ChromaFusion Mary Kay - Matte - Espresso', 25.90],
#            ['	Sombra ChromaFusion Mary Kay -Matte - Mahogany', 25.90],
#            ['Sombra ChromaFusion Mary Kay - Matte - Cinnabar', 25.90],
#            ['Sombra ChromaFusion Mary Kay - Matte - Hazelnut', 25.90],
#            ['Sombra ChromaFusion Mary Kay -Matte - Biscotti', 25.90],
#            ['	Sombra ChromaFusion Mary Kay - Cintilante - Crystalline', 25.90],
#            ['Sombra ChromaFusion Mary Kay - Cintilante - Rustic', 25.90],
#            ['Sombra ChromaFusion Mary Kay - Cintilante - Granite', 25.90],
#            ['Sombra ChromaFusion Mary Kay - Cintilante - Shiny Penny', 25.90],
#            ['	Sombra ChromaFusion Mary Kay - Cintilante - Rose Gold', 25.90],
#            ['Sombra ChromaFusion Mary Kay - Cintilante - Moss', 25.90],
#            ['	Sombra ChromaFusion Mary Kay - Cintilante - Sweet Plum', 25.90],
#            ['Sombra ChromaFusion Mary Kay - Cintilante - Golden Mauve', 25.90]]

# sombraa.each do |produto|
#   Product.create(name: produto[0], price: produto[1], category_id: 19)
# end

# paleta = [['Paleta Chromafusion™ Mary Kay - Cool Smoke', 119.90], ['Paleta Chromafusion™ Mary Kay - Sweet Plum', 119.90],
#           ['Paleta Chromafusion™ Mary Kay - Cheer Neutrals', 119.90], ['	Paleta Chromafusion™ Mary Kay - Working Overtime', 119.90],
#           ['	Paleta Chromafusion™ Mary Kay - Smoky Greys', 119.90]]

# paleta.each do |produto|
#   Product.create(name: produto[0], price: produto[1], category_id: 19)
# end


# fragancias = [['Clever Dare™ Deo Colônia, 30 ml', 99.00], ['Hello Brilliant Deo Colônia, 50 ml', 69.00],
#               ['Upbeat™ for Her Deo Colônia, 60ml', 89.00], ['	Clever Deo Colônia, 30ml', 99.00],
#               ['Wish Deo Colônia, 60 ml', 119.00], ['	Black Diamonds™ Deo Colônia, 60 ml', 119.00],


#               ['	Modern Charm™ Deo Parfum, 50 ml', 129.00], ['	Pink Diamonds Intense™ Deo Parfum, 60 ml', 129.00],
#               ['	Forever Diamonds Intense™ Deo Parfum, 60 ml', 129.00], ['Love Fearlessly Deo Parfum, 50ml', 169.00],
#               ['	Live Fearlessly Deo Parfum, 50 ml', 169.00], ['	Dream Fearlessly Deo Parfum, 50ml', 169.00], ['	Cityscape™ for Her Eau de Parfum, 50ml', 279.00],


#               ['	Free Spirit Sport Deo Colônia, 100ml', 95.00], ['	Free Spirit™ Deo Colônia, 100ml', 95.00],
#               ['	Free Spirit Ocean Deo Colônia, 100 ml', 95.00], ['	Upbeat™ for Him Deo Colônia, 75ml', 95.00],
#               ['Authentic Hero Deo Colônia, 100ml', 115.00], ['	Upscale Black® Deo Colônia, 75 ml', 119.00]]

# fragancias.each do |produto|
#   Product.create(name: produto[0], price: produto[1], category_id: 20)
# end

# Novos pinceis MAry kay

TypePayment.create(description: "Credito")
TypePayment.create(description: "Debito")
TypePayment.create(description: "Avista")


User.create(name: 'Lucas Martins', email: 'admin@admin.com', cpf: "046.499.872-70", password: '123456', type_user_id: 1, type_payment_id: 2, city_id: 1, situation: true, status: true)
User.create(name: 'Gabriel Moita', email: 'consultor1@admin.com', cpf: "222.222.222-22", password: '123456', type_user_id: 2, type_payment_id: 1, city_id: 1, situation: true, status: true)

# Product.create(categories_id: 1, name: "seila", price: 12)
# Product.create(categories_id: 3, name: "seila", price: 122)
# Product.create(categories_id: 2, name: "seila", price: 12)
# Product.create(categories_id: 1, name: "seila", price: 44)
# Product.create(categories_id: 3, name: "seila", price: 24)
# Product.create(categories_id: 2, name: "seila", price: 167)
