Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856418;
	b=FNHC5aEwD4K3kSSGgi1AjDP/8XQJuoX2B3xmqjaA3Y8/ckDMCV5b8Ey+Yg0Q+ehYmrxw
	 VXGqRM/94Woy59rJLnJ4azo2NC7U0R2wUUVOV0QSgcGDrCyoKu9fq3X+rTXlxTmCPmBbp
	 YQ+H1QI+vMBALmfUXYgC40Hk51czLFuE/AQpz8s7+6xdi7hxKyX/cuvBen75pOnueV3EA
	 Gw5uVZD77RYptQaSlEMFtv0evY4fuR+wEwy7Mlzge2Z97SdLzpYRNu8DbcHOwrug6Fxpf
	 IrjkSvLKFNm5DYyCN/WnEGrqu/oVFslxM06XV0ef2hvCoP1vn6Q+qqK0dP5w4KrYnnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AA6KsmHP7UtPMwlW/SAvIAsT4JcjamB+ymcx4tzGCQE=;
	b=u2oYxTb6sXOcfpSEhQrZ4RYGA/oW12Cmqg95BTkxzIO+yYQFxlPCZ9h4ydBfk7jXjgqw
	 DD3Hfgyj0L6HTNrq43xKt3BSH31olzrYWQthvyeNxXJk1y0/lPyUCKL3SfeXdbT41sFCO
	 LUQZ7oj8V9an296fvuzmbB/inYz9+0B3u+GBm2AL+yHTpd+cfDP+1+LjbePn+GnbyZibh
	 o4XwtKM2eqrRZRiCT5z/F0VTfq52LD9m8E68hEP1Va2rPKlrg9eTX5h3/sUTmKAmpVjKX
	 05C1yLunJPm3DzpTT4FMP7XCVhb7F5Xb5bC5AVPppU0LysXlQK6KhRz3x8EiwAT8btg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=elmeS6yp;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15BD1606A335
	for <keyrings@vger.kernel.org>; Wed,  9 Dec 2026 22:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15BD1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=elmeS6yp
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-cdece95eca4so653812a12.1
        for <keyrings@vger.kernel.org>; Wed, 09 Dec 2026 14:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796856416; x=1797461216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AA6KsmHP7UtPMwlW/SAvIAsT4JcjamB+ymcx4tzGCQE=;
        b=elmeS6yp8OzR/ZOutWUcIajSDh0egxLBfbWPyrRasrLVOut0S9dDTNCMrLbfT6zanG
         +MyipR2zjVicQQAcplPCbIUziQAsfUJYGt3rAMZeFyN2AkS2kS961ogLJoPP2RqJ+N+Y
         LduEM0xlxuTwRjZiQ0Xvw2vpCD5XOBYq4/y1bOOE3rJAV67BIExjDkRnV8CnDzwqK6k7
         tkarU0aNLHmMSYQW7WibTMIR+agyy31oLM8h5QGDZm4xyjO7aGl+QgG8hbbIX47xZbsO
         tObCwFM5m8nv2v1uJnp0dv4ZMqLrvnavXkV2eutW/xJiqyME+q/bbJQoPc8ZQsXT7bBC
         jFKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856416; x=1797461216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AA6KsmHP7UtPMwlW/SAvIAsT4JcjamB+ymcx4tzGCQE=;
        b=P+ra0/g3hYfjTAgj3wpGLBODNyK3J4NWdFpuswZP7LG8PKSWb2KH0skkiJCpfXpzTS
         kNeeX7BBN7gp+zdb4CRH64vUoIWlUj3BrJhLs4CHTo1oFaS1RXuuGqtdbmC5Eab6gsqM
         81hFD0/HbbRPZ9vHFndC43W8dXMFsmT4h1ypFTI1AinsJo4lCF2fO6xNx1h7wqk9nxpW
         Uv1Uo6btr/9P2vXpelaHwHpbOWuQTVrDLkufS8zMoTsNWsVENyGMqhz9fQvzQNzKVCWg
         Pa72xgcBaA9+28CU2u6fVmGyzxz9CxzBPIt51gdktyWsq9JOXgc8zZv9lIwx4q6Aeahd
         3P1A==
X-Forwarded-Encrypted: i=1; AL+hErE3uOXd40Zd3Hsu+WrL4yhr5r2l/j2HHPCoQ9LUwEnAEt9xBmKDhByBJTzTZFMe15EXqwYHVQ/kvQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHKfZfHpj41ukhrgy6cUp9U1nflKNnaIcabS+Xqm9gBxphdCZ/L
	xrd4Vs/bAe2ab12ZzL+/YoP7QhGxl9nivICB68/bMZEbFIKpkIl7jHjtEzFEJ9YcIrUpe/rOeP7
	FewCsz5y29OhgIKAw2ryYrOYmVSHEQ2dMoRjumXf7T/p3HblieLWO
X-Gm-Gg: AZFdTZem9lURiRAPdY1qyh8FjrfP5S86v8WAk9FcMxJCt2Kspqqbvse5zSZhWxKbV13
	Pda0DOq5jw5zBDLFh9yB1jX5dp3ZWUuLEsV4qyi7b+N/tfNMEhh2LTi181JHb440vOcNMxdcnrW
	/4LMgxCWTyH8NzYlRimCiMwJOjyOKJjbWLomab+yuGBqTVTBg4LwEgEf2zdks5Mqz4bvifLKAjI
	HNIJaQ2iDEXFLTQnD4+jXromhCrb7lJQ8pUfxqpHrK536ThWq99WyvJMbxFtaYNplH9Tbjzu087
	Yc4FT34R5a/fGPGb3A8fEH6GMw/ARaBCqb00k7kPbkCgfy3e7/aJGbMIkDnYYAKH+7aUJwPLukl
	OQ1su1OnPwzA+AY6plfOYkQqGtLw=
X-Received: by 2002:a17:90b:2f08:b0:3a4:9dd7:296f with SMTP id 98e67ed59e1d1-3b86f6db88cmr4107574a91.40.1796856416501;
        Wed, 09 Dec 2026 14:46:56 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8a0503291sm198419a91.8.2026.12.09.14.46.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 14:46:56 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>
Cc: Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Mat Martineau <martineau@kernel.org>,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] KEYS: Check for keyring cycles through restrictions
Date: Wed,  9 Dec 2026 14:46:53 -0800
Message-ID: <bb2b38c4-08a1-4d4c-b1d5-ae14127caf09@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <7ddda417-d788-418b-bdce-b36940c772c8@mid.andrii.net>
References: <7ddda417-d788-418b-bdce-b36940c772c8@mid.andrii.net>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

A restriction that names a keyring holds a reference on it, just as a
link does. keyring_detect_cycle() follows links only and
keyring_detect_restriction_cycle() follows restrictions only, so a
cycle made of one of each passes both: restrict keyring A by keyring B
and link A into B, in either order. Once nothing else refers to them, A
and B hold each other and are never freed, and their owner stays
charged for them.

Make the cycle detector walk the keyring that a restriction names as
one more child of the restricted keyring, within the same depth limit,
and use it for the restriction check too: a keyring must not be
reachable, through links or restrictions, from the keyring that its
restriction would hold. keyring_restrict() now takes
keyring_serialise_link_lock, so that a link and a restriction cannot
pass each other's check.

Restricting a keyring by one that already links it, such as the session
keyring it sits in, now fails with -EDEADLK, and a chain of links and
restrictions deeper than the search depth with -ELOOP.

Fixes: 6563c91fd645 ("KEYS: Add KEYCTL_RESTRICT_KEYRING")
Cc: stable@vger.kernel.org
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
Found by an AI code review agent while it reviewed 1/2; reproduced in a
guest on an unmodified kernel, without kernel changes or fault
injection.
Tested on mainline d14d00a5fea1 with 1/2 (KASAN, panic_on_warn=1):
both orders are refused with EDEADLK and nothing stays allocated; a
keyring restricted by a sibling keyring still works. The same on
36727e33dc6a.
keyring_restrict() now takes keyring_serialise_link_lock after
keyring->sem, the order of __key_link_lock(); a lockdep build ran
the same tests with no report.
Not done: the keyutils test suite, any stable kernel.
The diff is over the 100 lines that stable takes; say if you want
it split.
The Fixes: commit wrote the check; a restriction could first name
a keyring with 7e3c4d22083f, in the same release.

This patch was produced with an AI coding assistant and reviewed by the
submitter.

The walk keeps no record of visited keyrings. With a restriction as
one more child its worst case is about (f+1)^6 keyrings for a fan-out
of f, against f^6 today.

It does not free a cycle made before it; a walk that runs into one
returns -ELOOP. keyring_serialise_restrict_sem is now always taken
with the link mutex and could go in a cleanup.

"KEYS: Replace assoc_array with rhashtable" (v13 6/7) rewrites this
walk; this needs redoing on top of it if that goes first.

 security/keys/internal.h |  1 +
 security/keys/keyring.c  | 85 ++++++++++++++++++++++++++++++++--------
 2 files changed, 70 insertions(+), 16 deletions(-)

diff --git a/security/keys/internal.h b/security/keys/internal.h
index eb3db4b9e7f8..ce79c7fe05f6 100644
--- a/security/keys/internal.h
+++ b/security/keys/internal.h
@@ -124,6 +124,7 @@ struct keyring_search_context {
 #define KEYRING_SEARCH_SKIP_EXPIRED	0x0020	/* Ignore expired keys (intention to replace) */
 #define KEYRING_SEARCH_RECURSE		0x0040	/* Search child keyrings also */
 #define KEYRING_SEARCH_ALL_KEYRINGS	0x0080	/* Look inside invalidated/revoked keyrings */
+#define KEYRING_SEARCH_RESTRICT_KEYS	0x0100	/* Look behind keyring restrictions also */
 
 	int (*iterator)(const void *object, void *iterator_data);
 
diff --git a/security/keys/keyring.c b/security/keys/keyring.c
index 99b60cb36b6f..56c31866b5c8 100644
--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -668,6 +668,19 @@ static int search_keyring(struct key *keyring, struct keyring_search_context *ct
 	return assoc_array_iterate(&keyring->keys, ctx->iterator, ctx);
 }
 
+/*
+ * Get the keyring that a keyring's restriction holds, if it holds one.
+ */
+static struct key *keyring_restriction_keyring(const struct key *keyring)
+{
+	const struct key_restriction *keyres = keyring->restrict_link;
+	struct key *trusted = keyres ? READ_ONCE(keyres->key) : NULL;
+
+	if (trusted && trusted->type == &key_type_keyring)
+		return trusted;
+	return NULL;
+}
+
 /*
  * Search a tree of keyrings that point to other keyrings up to the maximum
  * depth.
@@ -720,6 +733,34 @@ static bool search_nested_keyrings(struct key *keyring,
 	/* Start processing a new keyring */
 descend_to_keyring:
 	kdebug("descend to %d", keyring->serial);
+
+	/* A restriction that names a keyring holds a reference on it as a
+	 * link does.  The cycle detector walks that keyring as one more
+	 * child of this one, ahead of the links and within the same depth
+	 * limit.  The stacked position has no node, to tell it from a link.
+	 */
+	if (ctx->flags & KEYRING_SEARCH_RESTRICT_KEYS) {
+		key = keyring_restriction_keyring(keyring);
+		if (key) {
+			if (ctx->iterator(keyring_key_to_ptr(key), ctx))
+				goto found;
+
+			if (sp >= KEYRING_SEARCH_MAX_DEPTH) {
+				ctx->result = ERR_PTR(-ELOOP);
+				return false;
+			}
+
+			stack[sp].keyring = keyring;
+			stack[sp].node = NULL;
+			stack[sp].slot = 0;
+			sp++;
+
+			keyring = key;
+			goto descend_to_keyring;
+		}
+	}
+
+search_this_keyring:
 	if (!(ctx->flags & KEYRING_SEARCH_ALL_KEYRINGS) &&
 	    (keyring->flags & ((1 << KEY_FLAG_INVALIDATED) |
 			       (1 << KEY_FLAG_REVOKED))))
@@ -862,6 +903,8 @@ static bool search_nested_keyrings(struct key *keyring,
 	node = stack[sp].node;
 	slot = stack[sp].slot + 1;
 	kdebug("ascend to %d [%d]", keyring->serial, slot);
+	if (!node)
+		goto search_this_keyring;
 	goto ascend_to_node;
 
 	/* We found a viable match */
@@ -1011,22 +1054,21 @@ static struct key_restriction *keyring_restriction_alloc(
  */
 static DECLARE_RWSEM(keyring_serialise_restrict_sem);
 
+static int keyring_detect_cycle(struct key *A, struct key *B);
+
 /*
- * Check for restriction cycles that would prevent keyring garbage collection.
- * keyring_serialise_restrict_sem must be held.
+ * Check for cycles that would prevent keyring garbage collection: the keyring
+ * to be restricted must not be reachable, through links or restrictions, from
+ * the keyring that its restriction would hold.
+ * keyring_serialise_restrict_sem and keyring_serialise_link_lock must be held.
  */
-static bool keyring_detect_restriction_cycle(const struct key *dest_keyring,
-					     struct key_restriction *keyres)
+static int keyring_detect_restriction_cycle(struct key *dest_keyring,
+					    struct key_restriction *keyres)
 {
-	while (keyres && keyres->key &&
-	       keyres->key->type == &key_type_keyring) {
-		if (keyres->key == dest_keyring)
-			return true;
-
-		keyres = keyres->key->restrict_link;
-	}
+	if (!keyres->key || keyres->key->type != &key_type_keyring)
+		return 0;
 
-	return false;
+	return keyring_detect_cycle(dest_keyring, keyres->key);
 }
 
 /**
@@ -1077,15 +1119,22 @@ int keyring_restrict(key_ref_t keyring_ref, const char *type,
 	down_write(&keyring->sem);
 	down_write(&keyring_serialise_restrict_sem);
 
-	if (keyring->restrict_link) {
+	/* Hold off links as well: a link and a restriction must not pass
+	 * each other's cycle check.
+	 */
+	mutex_lock(&keyring_serialise_link_lock);
+
+	if (keyring->restrict_link)
 		ret = -EEXIST;
-	} else if (keyring_detect_restriction_cycle(keyring, restrict_link)) {
-		ret = -EDEADLK;
-	} else {
+	else
+		ret = keyring_detect_restriction_cycle(keyring, restrict_link);
+
+	if (!ret) {
 		keyring->restrict_link = restrict_link;
 		notify_key(keyring, NOTIFY_KEY_SETATTR, 0);
 	}
 
+	mutex_unlock(&keyring_serialise_link_lock);
 	up_write(&keyring_serialise_restrict_sem);
 	up_write(&keyring->sem);
 
@@ -1235,6 +1284,9 @@ static int keyring_detect_cycle_iterator(const void *object,
  * Tree B is walked whatever the state of its keyrings.  An invalidated keyring
  * keeps its links, and the references they hold, until it is destroyed, and
  * keyring_gc() leaves it alone, so nothing would break a cycle through one.
+ *
+ * The walk also looks behind the restriction of each keyring, as the keyring
+ * that a restriction names is held by a reference too.
  */
 static int keyring_detect_cycle(struct key *A, struct key *B)
 {
@@ -1248,6 +1300,7 @@ static int keyring_detect_cycle(struct key *A, struct key *B)
 					   KEYRING_SEARCH_NO_CHECK_PERM |
 					   KEYRING_SEARCH_DETECT_TOO_DEEP |
 					   KEYRING_SEARCH_ALL_KEYRINGS |
+					   KEYRING_SEARCH_RESTRICT_KEYS |
 					   KEYRING_SEARCH_RECURSE),
 	};
 
-- 
2.53.0

