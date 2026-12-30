Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636756;
	b=hnL5FZrOcz0LqXU8WSjQmt0wBgTD79jKaTRCp+1VefF/xCsYtfV/lQFrVHQ1S2VKl+MY
	 YWrfe9hXRVZTlTpDZ1FOFltGz9fWe4+upQTiqDkEJ1JXWaeLIDPbBb79vD4TDAh3Tql+k
	 asawK9kNX3fyeZNs2yNjTCVazPVORJDxagI+jBjMbNvdd0xIlQyrCHVuhClDvzNKyPWAO
	 NKWu4ES2eh+dgHpLMyImeuNBknOaB+tA74TbCb2Y/93e7BA2TYCL0qxDLJlxU/MfyMkoB
	 ENHGxlpVVKsbbqPtXlRKOMrDcGIYGlNcUCGZoqK9Byq24bpGfPFK1ksCFm0VXdYjykw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A/1adu4QO2hKOHrajQ57J19+7FZxSKfHeOPlYjNjgoc=;
	b=22m+smlBntJ9Ll0Fx+BdJf6MivgLMGbaJBKsHalGmuX7J2N6biTXTVw7fhZh802wAzPb
	 ICjZZSqbmQaW/tUgxT+laAWGU4pGBmT0AdGeAC/9IUwJYF3wnH19U1/qnWx8kTfA5OhO8
	 8732fQT0TSgvqtWegx048ZotKX9e7PyvkuvzCWCijyOai6k8TeuqqCt95EJ82DGN+lKHK
	 QxIq//CJs6jWxdPdCsnVqWOTa8Cmk8BcYghJLNvOUq5V39dJUUIuAv/TmP7bblL99or3u
	 eFIiKjsOvDpmf3ZUR+22TOCyI4gQz0JiiKtRp/ba7ixuQh64FCNjWQb6KQ/bvkjLgMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05bG71hk;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A266606A682
	for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 13:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A266606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05bG71hk
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f7607efdb3so63892555ad.3
        for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 05:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636756; x=1799241556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A/1adu4QO2hKOHrajQ57J19+7FZxSKfHeOPlYjNjgoc=;
        b=05bG71hk5Q9P2OXEMmjU5T0z1mdXq5EmYPowWYkVF1O9qP3UqVGqK4+0jxRTdFZor9
         iK7fJhG1nVlPvlctUMVPBJbGHDejqiG9MxIXXOq2owKaBTDvHyHGEIH0w0+5IGtlo7xT
         CozK5lZh2/eBbzS2/d0Q+v5ZAk+ty2Su32HFhrHd/sxQWpNUHOzAjkvoU37Rf8hH21GS
         vX7M1Zr995fMs+cxMZgiXQHLJbwEa4aZdUii2F5Io9E8ayDuF9y0in/kM2I33fahAho6
         /YWkIuVcL4r+iKgV6DRa5AxFptf9VEp1gd4BICSXGu9LQ3gVLGpflfvBQ6sD0Bt+LiAA
         tRrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636756; x=1799241556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A/1adu4QO2hKOHrajQ57J19+7FZxSKfHeOPlYjNjgoc=;
        b=0VXhGnWbFM0dql3o6TfcWYFzZX887s8bXl7F//khzO4opvsVjmFh3bfvYE5NauTaaN
         qq+Uyo1AZQBSlxNodwDPVNBG6E1FzKfqTN8yym3PbWZEXz7laHfOxIAd8v1Ca8jEw5rF
         3PolTitCWgHLztEIWfoJVU0zIgS8pXZRirUFbXUHVyGTTdjqsHff5NO130brVXytOgBr
         YGpvxSwaWYTzMlnUPbL3MMERR5MhiMOheEsWiTR+j/7qT4GvYBzuS9gCrX4tyLHuEZLD
         61Bnrwondx027Gey8WqULRHYR155a9OyusRSjkdrSw3DsdmpY+GlhFoD/HEpFXaG+2j+
         7oRA==
X-Forwarded-Encrypted: i=1; AL+hErEUY1M3QrGcGfFGYR1tgR1mWtvvkluB4yAivMasbJYt4sx3qbihCQ4YBPL+LBltCLmOPPTA25sTVA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH8lPY72u6WNeL/A7qoLBIb8XfT+dRBSWv29N8krX9x/+tL8fNt
	hJe8269YrrLbG+oDTW00lQwiPYsb1OP6w9q4uEJky9KBTtv33TXKajsq
X-Gm-Gg: AZFdTZcH5tJSQaq/b3iX1QjkLcgEjVJdtR+U5bjid0aJJXF4FSbHBib3IPPegDpBEig
	HptTtHn2mk2G+kycKN20WxH8x1Zjp9w4IbZe4wc8cvP1azt9Iugp/+TXuRrE7knJ6ejfhGCMDav
	I0h8UCjs8MSsr48HuDgpbCCrAmKKtqR1WytnYhqlBCxVJzO90iz6bIroM0wCsouatK4YcdO0MZM
	IMc5iIZ8em+Kb27fPKkouw/aOFh8Q3w1LRLADOg1qqzyOFBvb6iG6X6qEmlF8M2R50kCbQTmqk+
	nwB+8xxSewHGfK77yjIBG8BKVFfOq7E3wmA+H5ETz79SrOOMJSBVPqIiL0HBDo27lZBtvMlBJWJ
	mw3uNgGzJySE0xmXh4Bzl7NvXwATlxu5ENaTlURKlaKR9vYUYbvcv1mooz3BuIoeVl/KMTxDBXX
	vckp9ZP5Ye+/Brbeym/n7UHP09sB3d7rpxPQOkM1ydE00F40kfIpt1Ll9ejfWUdwqtCbKwXS5m8
	EHFghexrwqcvhxiYKaAYBp/IfbyqptNGN/dJp3WLUpUQ+N8GY8V0QLvfOBgufQvw9Rp2pk3HBtg
	b6e+SXlfyE9OJgV9jtFTtbyzkBtlq2RBFm8CgiTNJWuQB03IVT/gNwEu1fUTEGpXRd1hv2bcRKR
	UTXSvvA5TBG9i7g60ysoxgykc+hz5BKTg+iu9Pv4WpXP8NnrRzHOL4UevjOwmUFagbxXefyapv+
	t7UQAP6EXTexJ1vc2/M0cVFadO
X-Received: by 2002:a17:902:f789:b0:2e9:9522:ed3a with SMTP id d9443c01a7336-2f772325c26mr211709235ad.22.1798636755676;
        Wed, 30 Dec 2026 05:19:15 -0800 (PST)
Received: from localhost.itotolink.net ([42.117.110.163])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm221730825ad.72.2026.12.30.05.19.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:19:15 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: dhowells@redhat.com,
	jarkko@kernel.org
Cc: paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] KEYS: limit the number of links a nested keyring search looks at
Date: Wed, 30 Dec 2026 20:17:42 +0700
Message-ID: <20261230131743.1916-2-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230131743.1916-1-ihopenre@gmail.com>
References: <20261230131743.1916-1-ihopenre@gmail.com>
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

search_keyring_tree() limits how deep a search goes, but not how much work
it does. A keyring that is linked from several parents is searched again
through each of them, so the work can grow exponentially with the depth.
The search runs under rcu_read_lock() and does not check for signals.

An unprivileged user can build such a tree within the default key quota.
On 7.4.0+ in a VM with 2 vCPUs, a single request_key() call then ran for
about 25 s and triggered an RCU stall warning. The task ignored SIGKILL,
and another task bound to the same CPU did not run until the search ended.

Count the links that the search looks at and fail it with -ELOOP after
2^18 of them. Count links to revoked keyrings and to keyrings without
search permission as well, and all keys in a keyring if the key type needs
an iterative search. Skipping those is cheap, but it can be repeated just
as often.

Let all keyrings searched by one search_process_keyrings_rcu() call share
the limit. Report -ELOOP from there even if another keyring was searched
without finding a match. Otherwise request_key() would treat the key as
missing and go on to construct a new one.

keyring_detect_cycle() uses the same search, so linking a keyring whose
own tree exceeds the limit now fails with -ELOOP. In a tree over the
limit, a key may not be found even though it is linked. Reaching 2^18
links without linking keyrings repeatedly takes far more keys than the
default quota of 200 allows a non-root user.

With this change the call above returns -ELOOP within 10 ms.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 security/keys/internal.h     |  2 ++
 security/keys/keyring.c      | 15 +++++++++++++++
 security/keys/process_keys.c |  6 ++++++
 3 files changed, 23 insertions(+)

diff --git a/security/keys/internal.h b/security/keys/internal.h
index 4cf6b8070..b29c56527 100644
--- a/security/keys/internal.h
+++ b/security/keys/internal.h
@@ -134,6 +134,8 @@ struct keyring_search_context {
 
 	/* Internal stuff */
 	int			skipped_ret;
+	unsigned int		nr_visited;	/* Links charged to this search */
+	bool			too_many;	/* Search was cut short */
 	bool			possessed;
 	key_ref_t		result;
 	time64_t		now;
diff --git a/security/keys/keyring.c b/security/keys/keyring.c
index 5080047ae..d45c207db 100644
--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -31,6 +31,12 @@
  */
 #define KEYRING_SEARCH_MAX_DEPTH 6
 
+/*
+ * A keyring can be reached through many paths, so the depth limit alone does
+ * not bound the search.  Bound the number of links it looks at as well.
+ */
+#define KEYRING_SEARCH_MAX_VISITS (1U << 18)
+
 /*
  * Keyrings are inserted at the head of @list, other keys at the tail, so
  * recursive search can stop at the first non-keyring.
@@ -621,6 +627,7 @@ static int search_keyring(struct key *keyring, struct keyring_search_context *ct
 		return ctx->iterator(key, ctx);
 	}
 
+	ctx->nr_visited += keyring_nr_links(keyring);
 	return keyring_iterate(keyring, ctx->iterator, ctx);
 }
 
@@ -659,6 +666,14 @@ static int search_keyring_tree(struct key *keyring,
 			return -ELOOP;
 		}
 
+		/* Charge for keyrings that get skipped below, too. */
+		if (ctx->nr_visited >= KEYRING_SEARCH_MAX_VISITS) {
+			ctx->too_many = true;
+			ctx->result = ERR_PTR(-ELOOP);
+			return -ELOOP;
+		}
+		ctx->nr_visited++;
+
 		if (!(ctx->flags & KEYRING_SEARCH_NO_CHECK_PERM) &&
 		    key_task_permission(make_key_ref(key, ctx->possessed),
 					ctx->cred, KEY_NEED_SEARCH) < 0)
diff --git a/security/keys/process_keys.c b/security/keys/process_keys.c
index c878a5f8d..1e62078ae 100644
--- a/security/keys/process_keys.c
+++ b/security/keys/process_keys.c
@@ -526,6 +526,10 @@ key_ref_t search_process_keyrings_rcu(struct keyring_search_context *ctx)
 	struct request_key_auth *rka;
 	key_ref_t key_ref, ret = ERR_PTR(-EACCES), err;
 
+	/* all the keyrings searched below share one limit */
+	ctx->nr_visited = 0;
+	ctx->too_many = false;
+
 	key_ref = search_cred_keyrings_rcu(ctx);
 	if (!IS_ERR(key_ref))
 		goto found;
@@ -557,6 +561,8 @@ key_ref_t search_process_keyrings_rcu(struct keyring_search_context *ctx)
 	/* no key - decide on the error we're going to go for */
 	if (err == ERR_PTR(-ENOKEY) || ret == ERR_PTR(-ENOKEY))
 		key_ref = ERR_PTR(-ENOKEY);
+	else if (ctx->too_many)
+		key_ref = ERR_PTR(-ELOOP);
 	else if (err == ERR_PTR(-EACCES))
 		key_ref = ret;
 	else
-- 
2.53.0

