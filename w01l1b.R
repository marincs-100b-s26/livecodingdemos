# R as calculator
1 / 200 * 30
(59 + 73 + 2) / 3
sin(pi / 2)

# Create variables through _assignment_
x <- 3 * 4
# Notice it's not printed, just stored. Visible in the _Environment_ panel.

# Create a _vector_ of multiple values with c()
primes <- c(2, 3, 5, 7, 11)
# Arithmetic and other operations work on the whole vector at once
primes * 2
primes - 1

# Naming variables. Start with a letter, can also have numbers, _, and .
i_use_snake_case <- 1
otherPeopleUseCamelCase <- 2
some.people.use.periods <- 3
And_aFew.People_RENOUNCEconvention <- 4

# Inspect an object
x
# Use tab for autocomplete
i_use_snake_case

# Typos are unforgiving
r_rocks <- 2^3
r_rock
R_rocks
r_rocks

# Calling functions. Name of the function, parentheses, parameters separated by
# commas.
sin(pi / 2)
# Make a _seq_uence
seq(from = 1, to = 10)
# You don't have to name parameters, if you give them in the right order.
seq(1, 10)

# Parentheses have to be matched. Also quotation marks, which make strings of
# text.

#seq(1, 10

# notice the +. Hit Esc to get out.

# x <- "Orcinus orca
# That plus is back

x <- "Orcinus orca"
str_to_upper(string = x)

# In pairs, find three of each of the following: function name, parameter
# (name-value pairs), and strings.
ggplot(data = penguins,
       mapping = aes(x = flipper_length_mm, y = body_mass_g)) +
  geom_point(mapping = aes(color = species, shape = species)) +
  geom_smooth(method = "lm") +
  labs(title = "Body mass and flipper length",
       subtitle = "Dimensions for Adelie, Chinstrap, and Gentoo Penguins",
       x = "Flipper length (mm)", y = "Body mass (g)",
       color = "Species", shape = "Species") +
  scale_color_colorblind()

