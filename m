Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687209;
	b=p3ae9gcELyslVfZzxA+8DBZ2HOLDO5FfmXKbannLfVHiZTfB3pz9BoHXm5tPYHSVA5fW
	 3X8B6eA9fnqB6954uRDDqkont7MlbygSP1F+gg4VRqVi9c/mVPyIrZuy17tJG2i0LPiJw
	 hyukmixOyv4qZbjoZcWIuREOGfBMcsdF1LttGnjnqL3Vaayhi5wq6lzrkDnE9aX29RJO/
	 XlaRkgCt9kEEXoWB9Mdb6Ij81uHM9cCxqIyIgNMWfkkUTM0MLQFehkSR1GvBVcRTrzsRm
	 L/1MQYw7a2Df1qt4fTXwDms3npuG3LhTZEUmMLLvYHGbRyXcMBL06zuycXk39sHRjdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687209;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bIqNAw7GrCB1OBtKwp34NpSSqpvxDYfZqDaKUzHUwZE=;
	b=amXCaP8D5opdHfukS+diazyrEH/0crD1dc6nR3aOZWBPgWppQdG4Ba9Bl2yDzQPN8uuh
	 gumWPbMAWAQkDftSLTvhuwgzOFrWHRTnsX4yd6z0qDcgU2Va739mwp2MAs5OxMOhnFNya
	 20rFvw6stviZFYYYVoMSJJ1NT4g6q3kJwWSCTJyVjUUOMzn31flvH2d2SwDv4R5R00Nq2
	 eiNIPiVnoZtoya5FtkU2h7emmzcVZjklQurE9IKJ0jsoxZX36jEC92Az3ZaIBAG8GTtdZ
	 xMjoTwTF8ca7a2Mys/ljd2o/yy47MAEae2Lkhe2XoqLlWKk4gSI19LD/+ujH30VWx9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e70r58FI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 01F4B606A683;
	Thu, 31 Dec 2026 03:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e70r58FI
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 42A101F000DA;
	Thu, 31 Dec 2026 03:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798687208;
	bh=bIqNAw7GrCB1OBtKwp34NpSSqpvxDYfZqDaKUzHUwZE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e70r58FIw4bOC/ZHdrvECKmtqoGuZpeAJKf3gpfAAnmb06cioRN0nALaG+r0aoy3U
	 DrKCm5arQnmiTkHppYuC81FJtnVr4Wrq3zgbwwb8Iv9IGqa8hkuKNoF1rbRI4g4uKH
	 WVlqt4cronYlAWTPO8qbwwUi8PtfsBtRVozKfYm8CF0/DEvPPcpabmta4AfmqMc4HZ
	 Rr2Jvtb+dUrdU6eIpa4mKVFe/ZV0ivc2I5CMIyAY555CjFSKJOcTFFjRc2qAu2olCE
	 VPLCeveS9yhT95spbQK6RrSLHJokO8iJ7iJOEsPBqGWkZWLfSNGevjnFnVImUrl9Lj
	 c3e+ouPjAlLug==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-security-module@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	James Morris <jmorris@namei.org>,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] KEYS: Cache repeated searches by keyring and depth
Date: Thu, 31 Dec 2026 05:19:58 +0200
Message-ID: <20261231031959.943157-2-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261231031959.943157-1-jarkko@kernel.org>
References: <20261231031959.943157-1-jarkko@kernel.org>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When several paths lead to the same keyring, search_keyring_tree() can
traverse the same subtree once per path. The depth determines how far the
search can descend below that keyring.

Address this by reusing the cached error on subsequent visits, and
propagate -ENOMEM from xa_store() through search_cred_keyrings_rcu() and
search_process_keyrings_rcu().

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Reported-by: Lee Seong Hyeon <ihopenre@gmail.com>
Closes: https://lore.kernel.org/r/20261230131743.1916-2-ihopenre@gmail.com
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/keys/keyring.c      | 86 ++++++++++++++++++++++++++++++++----
 security/keys/process_keys.c | 14 ++++--
 2 files changed, 88 insertions(+), 12 deletions(-)

diff --git a/security/keys/keyring.c b/security/keys/keyring.c
index 5080047ae4d7..592361a9c5ce 100644
--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -20,6 +20,7 @@
 #include <linux/rhashtable.h>
 #include <linux/siphash.h>
 #include <linux/workqueue.h>
+#include <linux/xarray.h>
 #include <keys/keyring-type.h>
 #include <linux/uaccess.h>
 #include <net/net_namespace.h>
@@ -624,28 +625,73 @@ static int search_keyring(struct key *keyring, struct keyring_search_context *ct
 	return keyring_iterate(keyring, ctx->iterator, ctx);
 }
 
+/* Number of keyrings to visit before recording completed subtrees. */
+#define KEYRING_SEARCH_UNTRACKED 1024
+
+/* Record the last error (or zero) for each unsuccessful subtree search. */
+struct keyring_subtree_cache {
+	struct xarray done;
+	unsigned int visits;
+};
+
+static unsigned long keyring_cache_index(const struct key *keyring, int depth)
+{
+	BUILD_BUG_ON(sizeof(struct key) <= KEYRING_SEARCH_MAX_DEPTH);
+
+	return (unsigned long)keyring + depth;
+}
+
+static int keyring_cache_store(struct keyring_subtree_cache *cache,
+			       const struct key *keyring, int depth,
+			       key_ref_t result)
+{
+	return xa_err(xa_store(&cache->done, keyring_cache_index(keyring, depth),
+			       xa_mk_value(-PTR_ERR(result)),
+			       GFP_NOWAIT | __GFP_NOWARN));
+}
+
 /*
  * Depth-first search of @keyring and its nested keyrings.
  */
 static int search_keyring_tree(struct key *keyring,
-			       struct keyring_search_context *ctx, int depth)
+			       struct keyring_search_context *ctx,
+			       struct keyring_subtree_cache *cache, int depth)
 {
 	struct keyring_index *links;
 	struct keyring_link *link;
+	key_ref_t prev = NULL;
+	bool tracked = false;
+	bool nested = false;
+	void *entry;
 	int ret;
 
 	if (keyring->flags & ((1 << KEY_FLAG_INVALIDATED) |
 			      (1 << KEY_FLAG_REVOKED)))
 		return 0;
 
+	if (cache->visits < KEYRING_SEARCH_UNTRACKED) {
+		cache->visits++;
+	} else {
+		entry = xa_load(&cache->done, keyring_cache_index(keyring, depth));
+		if (entry) {
+			if (xa_to_value(entry))
+				ctx->result = ERR_PTR(-(long)xa_to_value(entry));
+			return 0;
+		}
+
+		tracked = true;
+		prev = ctx->result;
+		ctx->result = NULL;
+	}
+
 	if (search_keyring(keyring, ctx))
 		goto found;
 
 	if (!(ctx->flags & KEYRING_SEARCH_RECURSE))
-		return 0;
+		goto done;
 	links = rcu_dereference(keyring->index);
 	if (!links)
-		return 0;
+		goto done;
 
 	list_for_each_entry_rcu(link, &links->list, list) {
 		struct key *key = keyring_link_key(link);
@@ -654,23 +700,37 @@ static int search_keyring_tree(struct key *keyring,
 			break;
 		if (depth >= KEYRING_SEARCH_MAX_DEPTH) {
 			if (!(ctx->flags & KEYRING_SEARCH_DETECT_TOO_DEEP))
-				return 0;
+				break;
 			ctx->result = ERR_PTR(-ELOOP);
 			return -ELOOP;
 		}
+		nested = true;
 
 		if (!(ctx->flags & KEYRING_SEARCH_NO_CHECK_PERM) &&
 		    key_task_permission(make_key_ref(key, ctx->possessed),
 					ctx->cred, KEY_NEED_SEARCH) < 0)
 			continue;
 
-		ret = search_keyring_tree(key, ctx, depth + 1);
+		ret = search_keyring_tree(key, ctx, cache, depth + 1);
 		if (ret < 0)
 			return ret;
 		if (ret)
 			goto found;
 	}
 
+	if (tracked &&
+	    (nested ||
+	     ctx->match_data.lookup_type == KEYRING_SEARCH_LOOKUP_ITERATE)) {
+		ret = keyring_cache_store(cache, keyring, depth, ctx->result);
+		if (ret) {
+			ctx->result = ERR_PTR(ret);
+			return ret;
+		}
+	}
+
+done:
+	if (tracked && !ctx->result)
+		ctx->result = prev;
 	return 0;
 
 found:
@@ -686,7 +746,9 @@ static int search_keyring_tree(struct key *keyring,
 static bool search_nested_keyrings(struct key *keyring,
 				   struct keyring_search_context *ctx)
 {
+	struct keyring_subtree_cache cache;
 	struct key *key;
+	int ret;
 
 	kenter("{%d},{%s,%s}",
 	       keyring->serial,
@@ -718,7 +780,12 @@ static bool search_nested_keyrings(struct key *keyring,
 
 	ctx->skipped_ret = 0;
 
-	if (search_keyring_tree(keyring, ctx, 0) <= 0) {
+	xa_init(&cache.done);
+	cache.visits = 0;
+	ret = search_keyring_tree(keyring, ctx, &cache, 0);
+	if (!xa_empty(&cache.done))
+		xa_destroy(&cache.done);
+	if (ret <= 0) {
 		kleave(" = false");
 		return false;
 	}
@@ -764,7 +831,8 @@ static bool search_nested_keyrings(struct key *keyring,
  * Returns a pointer to the found key and increments the key usage count if
  * successful; -EAGAIN if no matching keys were found, or if expired or revoked
  * keys were found; -ENOKEY if only negative keys were found; -ENOTDIR if the
- * specified keyring wasn't a keyring.
+ * specified keyring wasn't a keyring; -ENOMEM if the search could not be
+ * completed for lack of memory.
  *
  * In the case of a successful return, the possession attribute from
  * @keyring_ref is propagated to the returned key reference.
@@ -777,7 +845,7 @@ key_ref_t keyring_search_rcu(key_ref_t keyring_ref,
 
 	ctx->iterator = keyring_search_iterator;
 	ctx->possessed = is_key_possessed(keyring_ref);
-	ctx->result = ERR_PTR(-EAGAIN);
+	ctx->result = NULL;
 
 	keyring = key_ref_to_ptr(keyring_ref);
 	key_check(keyring);
@@ -794,7 +862,7 @@ key_ref_t keyring_search_rcu(key_ref_t keyring_ref,
 	ctx->now = ktime_get_real_seconds();
 	if (search_nested_keyrings(keyring, ctx))
 		__key_get(key_ref_to_ptr(ctx->result));
-	return ctx->result;
+	return ctx->result ?: ERR_PTR(-EAGAIN);
 }
 
 /**
diff --git a/security/keys/process_keys.c b/security/keys/process_keys.c
index c878a5f8d47c..549882225e27 100644
--- a/security/keys/process_keys.c
+++ b/security/keys/process_keys.c
@@ -399,7 +399,7 @@ void key_fsgid_changed(struct cred *new_cred)
  *
  * Returns a pointer to the key with the key usage count incremented if
  * successful, -EAGAIN if we didn't find any matching key or -ENOKEY if we only
- * matched negative keys.
+ * matched negative keys, or -ENOMEM if a search could not be completed.
  *
  * In the case of a successful return, the possession attribute is set on the
  * returned key reference.
@@ -433,6 +433,8 @@ key_ref_t search_cred_keyrings_rcu(struct keyring_search_context *ctx)
 		case -ENOKEY: /* negative key */
 			ret = key_ref;
 			break;
+		case -ENOMEM:
+			goto found;
 		default:
 			err = key_ref;
 			break;
@@ -454,6 +456,8 @@ key_ref_t search_cred_keyrings_rcu(struct keyring_search_context *ctx)
 		case -ENOKEY: /* negative key */
 			ret = key_ref;
 			break;
+		case -ENOMEM:
+			goto found;
 		default:
 			err = key_ref;
 			break;
@@ -476,6 +480,8 @@ key_ref_t search_cred_keyrings_rcu(struct keyring_search_context *ctx)
 		case -ENOKEY: /* negative key */
 			ret = key_ref;
 			break;
+		case -ENOMEM:
+			goto found;
 		default:
 			err = key_ref;
 			break;
@@ -498,6 +504,8 @@ key_ref_t search_cred_keyrings_rcu(struct keyring_search_context *ctx)
 		case -ENOKEY: /* negative key */
 			ret = key_ref;
 			break;
+		case -ENOMEM:
+			goto found;
 		default:
 			err = key_ref;
 			break;
@@ -527,7 +535,7 @@ key_ref_t search_process_keyrings_rcu(struct keyring_search_context *ctx)
 	key_ref_t key_ref, ret = ERR_PTR(-EACCES), err;
 
 	key_ref = search_cred_keyrings_rcu(ctx);
-	if (!IS_ERR(key_ref))
+	if (!IS_ERR(key_ref) || key_ref == ERR_PTR(-ENOMEM))
 		goto found;
 	err = key_ref;
 
@@ -548,7 +556,7 @@ key_ref_t search_process_keyrings_rcu(struct keyring_search_context *ctx)
 			key_ref = search_cred_keyrings_rcu(ctx);
 			ctx->cred = cred;
 
-			if (!IS_ERR(key_ref))
+			if (!IS_ERR(key_ref) || key_ref == ERR_PTR(-ENOMEM))
 				goto found;
 			ret = key_ref;
 		}
-- 
2.47.3

