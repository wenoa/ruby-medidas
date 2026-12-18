module Medidas
  class UnidadSimple < Unidad
    def initialize(nombre, simbolo)
      super
      @unidades_divididas = {}
    end

    def *(cantidad_o_unidad)
      return Medida.new(cantidad_o_unidad, self) if cantidad_o_unidad.is_a? Numeric

      cantidad_o_unidad.multiplicar_por_unidad_simple(self)
    end

    def /(otra)
      @unidades_divididas.fetch(otra) {
        @unidades_divididas[otra] = UnidadDividida.a_partir_de(self, otra)
      }
    end
  end
end
