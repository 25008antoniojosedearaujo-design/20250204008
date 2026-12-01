from django.db import models


class Profile(models.Model):
    full_name = models.CharField("Naran kompletu", max_length=150)
    photo = models.ImageField("Fotografia perfil", upload_to="profile/", blank=True)
    title = models.CharField("Títulu / Profisaun", max_length=150)
    intro = models.TextField("Introdusaun badak")
    biography = models.TextField("Biografia", blank=True)
    birth_date = models.DateField("Data moris", null=True, blank=True)
    address = models.CharField("Fatin moris", max_length=200, blank=True)
    email = models.EmailField()
    phone = models.CharField("Telefone", max_length=30, blank=True)
    about = models.TextField("Deskrisaun kona-ba an rasik", blank=True)

    def __str__(self):
        return self.full_name


class Education(models.Model):
    institution = models.CharField("Naran instituisaun", max_length=200)
    level = models.CharField("Nivel edukasaun", max_length=100)
    start_year = models.PositiveIntegerField("Tinan hahú")
    end_year = models.PositiveIntegerField("Tinan remata", null=True, blank=True)

    class Meta:
        ordering = ["-start_year"]
        verbose_name_plural = "Education"

    def __str__(self):
        return f"{self.level} - {self.institution}"


class Skill(models.Model):
    name = models.CharField(max_length=80)
    level = models.PositiveSmallIntegerField("Nivel (0-100)", default=50)

    class Meta:
        ordering = ["-level"]

    def __str__(self):
        return self.name


class Project(models.Model):
    name = models.CharField("Naran projetu", max_length=150)
    description = models.TextField("Deskrisaun")
    image = models.ImageField("Fotografia", upload_to="projects/", blank=True)
    technologies = models.CharField("Teknolojia", max_length=250, help_text="Separa ho vírgula: Django, MySQL")
    link = models.URLField("Link projetu", blank=True)
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        ordering = ["-created_at"]

    def tech_list(self):
        return [t.strip() for t in self.technologies.split(",") if t.strip()]

    def __str__(self):
        return self.name


class Experience(models.Model):
    company = models.CharField("Instituisaun / Empresa", max_length=200)
    position = models.CharField("Kargu", max_length=150)
    start_date = models.DateField("Data hahú")
    end_date = models.DateField("Data remata", null=True, blank=True)
    description = models.TextField("Deskrisaun", blank=True)

    class Meta:
        ordering = ["-start_date"]

    def __str__(self):
        return f"{self.position} - {self.company}"


class ContactMessage(models.Model):
    name = models.CharField("Naran", max_length=120)
    email = models.EmailField()
    subject = models.CharField("Assuntu", max_length=200)
    message = models.TextField("Mensajen")
    created_at = models.DateTimeField(auto_now_add=True)
    is_read = models.BooleanField("Lee ona", default=False)

    class Meta:
        ordering = ["-created_at"]

    def __str__(self):
        return f"{self.name}: {self.subject}"