import jellyfish
jaro = jellyfish  # 别名兼容



class SimilarityEvaluator:
    def evaluate(self, query_predict, query_gold, db_id):
        return jellyfish.jaro_winkler_similarity(query_predict, query_gold)

