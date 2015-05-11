# Read from file
data <- read.csv("C:/path/to/your/csv/file/", sep = ";", header = T)

# Load required packages
require(ggplot2)
require(png)
require(scales)
require(grid)

# Check data
head(data)
data$Modelsize <- as.integer(data$Modelsize)
# If there is no header
#colnames(csabi) <- c("Size", "Change.Set", "Merge time")

# Draw to png with given size:
png("output", width = 550, height = 250)
# Select data to use
base <- ggplot(data)
# Draw lines
base + geom_line(aes(x = Modelsize, y = Merge,
                     col = as.factor(ChangeSet)),
                 size = 0.9) +
  #Draw points
  geom_point(aes(x = Modelsize, y = Merge,
                 col = as.factor(ChangeSet),
                 shape = as.factor(ChangeSet)),
             size = 4) +
  # Select color palette -- colorbrewer2.org
  scale_color_brewer(name = "label1", palette = "Set1") +
  # Select shapes
  scale_shape_manual(name = "label1", values=c(16,17,15,5)) +
  # Axis labels
  xlab("Model size (# of elements)") +
  ylab("Merge process time (sec)") +
  # White background
  theme_bw() +
  # Set font
  theme(text = element_text(face = "bold", size = 16)) +
  theme(legend.position = "top") +
  #Set margin
  theme(axis.ticks.margin = unit(c(5,-8,0,0), "mm")) + 
  #Set angle
  theme(axis.text.x = element_text(angle = 45)) +
  scale_y_continuous() +
  #Set special breaks
  scale_x_continuous(breaks=c(11710,23180,46728,87396,175754,354762))
# Finish the draw
dev.off()  