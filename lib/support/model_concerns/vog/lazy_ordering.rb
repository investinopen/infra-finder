# frozen_string_literal: true

module VOG
  module LazyOrdering
    extend ActiveSupport::Concern

    module ClassMethods
      # @param [Symbol] column
      # @return [ActiveRecord::Relation]
      def lazily_order(column, raw_direction = :asc)
        base = lazy_order_scope_for column

        expr = lazy_order_expr_for(column, raw_direction:)

        base.order(expr).lazy_order_after_scope_for(column, raw_direction:)
      end

      def lazy_order_column_for(column)
        method_name = :"#{column}_order_column"

        if respond_to?(method_name)
          public_send(method_name)
        else
          column
        end.then { |expr| lazy_order_column_validate(expr) }
      end

      def lazy_order_column_validate(expr)
        case expr
        in Array
          expr.map { lazy_order_column_validate(_1) }
        else
          arel_attrify(expr)
        end
      end

      def lazy_order_expr_for(column, raw_direction: "asc")
        direction = Support::GlobalTypes::SimpleSortDirection[raw_direction]

        method_name = :"#{column}_order_expression"

        if respond_to?(method_name)
          public_send(method_name, direction:)
        else
          attr = lazy_order_column_for column

          nulls = lazy_order_nulls_for(column, direction)

          case attr
          in Array
            attr.map { |a| lazy_order_apply_ordering(a, direction, nulls) }
          else
            lazy_order_apply_ordering(attr, direction, nulls)
          end
        end
      end

      # @param [Symbol] column
      # @param ["asc", "desc"] direction
      # @return [:first, :last]
      def lazy_order_nulls_for(column, direction)
        method_name = :"#{column}_order_nulls"

        if respond_to?(method_name)
          public_send(method_name, direction:)
        elsif direction == "desc"
          :first
        else
          :last
        end
      end

      # @param [Symbol] column
      # @return [ActiveRecord::Relation]
      def lazy_order_scope_for(column)
        scope_name = :"prepare_order_for_#{column}"

        if respond_to?(scope_name)
          all.public_send(scope_name)
        else
          all
        end
      end

      # @param [Symbol] column
      # @return [ActiveRecord::Relation]
      def lazy_order_after_scope_for(column, raw_direction: "asc")
        scope_name = :"after_order_for_#{column}"

        if respond_to?(scope_name)
          direction = Support::GlobalTypes::SimpleSortDirection[raw_direction]

          all.public_send(scope_name, direction:)
        else
          all
        end
      end

      private

      # @param [Arel::Attribute] attr
      # @param ["asc", "desc"] direction
      # @param [:first, :last] nulls
      # @return [Arel::Nodes::NullsLast, Arel::Nodes::NullsFirst]
      def lazy_order_apply_ordering(attr, direction, nulls)
        attr.public_send(direction).public_send(:"nulls_#{nulls}")
      end
    end
  end
end
