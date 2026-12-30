Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648293;
	b=tVBFglpXdulHLTD1Li3PZzJEph9WPoVnG+PfBetdbGZ/SLWWAeJYH97Q6+K6oKd+lAzo
	 rmfA3XCinY80Q7t6QDMUQxCjd6iDKWLxU/zsPKxPGyx0AK7oDcDBVoQ+7rJlKhBM8SbUp
	 MbNGLEsOVpOCGn7wUILtCVChfScVEc3GKGhkEzOY+RqtxszoaKi3hT7hUw6sl2nlHgLoc
	 XEWt1HYofurMycLxMtEtFEpXcw/uWZ+5Ii/HrdFOiynL884ITrLn6Yv7yhx0wWtz7NHiD
	 ucPm0oPR3BkO+A69XO4wheTL+PPTOwF4Ou1uzez81o5ban7KQ/cMGJCu4lS5In1RwDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A/1adu4QO2hKOHrajQ57J19+7FZxSKfHeOPlYjNjgoc=;
	b=HeXbULrfZCKbUG6mBgXnhen9ohAk8N3ziI0QT6IFtz38Mlr0zCnp39nT7GPoFHxlGP1t
	 ds2cgSZL92XLpcTuS9dcNnudc2A75P8zRPZVDcFi+mBczm/BwbSM8KmhcPR2D69QoZ8aO
	 sgLvj2HG1tS4lvDo+wgBDihEJJearPnWVuxPmOJOP22/Y0rJV6ibW5+VR8L91uTCZN6JT
	 LG3FykE6GHNQVkvdBE7JPq4/vQTfA21ypRBAs+5LXJvm6ytXrYqTrm6FsM540jPRusRLU
	 +dKgXMSSqR5We7otaiQo0tOzPfpd5T0THgRPbNXt9qtgl7fkBWaXpUWUAXGLw4Nb4BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iwqEAZ4S;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D644D606A683
	for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 16:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D644D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iwqEAZ4S
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so3004723a12.1
        for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 08:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798648292; x=1799253092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A/1adu4QO2hKOHrajQ57J19+7FZxSKfHeOPlYjNjgoc=;
        b=iwqEAZ4Sc+mM9dCs8V0UhMKwDkfo0A5FWphvEGl6An+4DJdfU/hXnT/gB13v8UwD3s
         x5pg+p1ofwCInzo1J+L74aPhb9CFDE0oEF4DuN28yNXxGj7tMTlY/bY/PsVCtYnwp/8S
         0FUw3BR5kTwePJGdgvJ9k5H5n6ZeNtLAgZUUTodhx4TTV6L9lTwc0iCemcE5Fuv/AwUI
         Gv3GEqhxxtSCT+6T6qxvglYjNEcJqyG4qMD6oVMqQpf+cmpYXq7lfhkxbPF30ZncBri0
         2Zhnjc1gp+gsn3EIJ931gBlRT9tag1l9e5vs3DbEaKq+/wc9p808TLWMgEz5y1dNkF+Z
         Gy5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798648292; x=1799253092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A/1adu4QO2hKOHrajQ57J19+7FZxSKfHeOPlYjNjgoc=;
        b=YDAFcoMVMH8JJPseYoSZCpDK10vBBPvm6nxdpCSSXpQoHo2OCgMaTZ1pXT0GpQ0taC
         O0AXGReGHMD284sQqjZPS3habm4KFv2+rGUhde7qDgqGkT+BorSBr/Pb7CvtjUwsOnZt
         kppUYmNXUGmLH7JqbJ2TWhUDXdruPJD/9eLy4ZT9FquY7d8qmI5iU4Sym+iVWZ0EqdDB
         T+qYXCsNi1YOkGHBlD5rhw2jZUQcILVcLzgQ7QbuS8QTBs8bohjeipBHWBAZLuXWF9Sj
         jKUKO1iPjShWZCGDY5EXo1xKZhln1MO4gU+WhtVWidNbl8Y9xjBeJD1qywINB7MJNYQK
         hZYA==
X-Forwarded-Encrypted: i=1; AL+hErHGZa0ep/D+9ke7Ho6HC2Zw6lx2LDVW3SmgcTQl2+OstkD3cDXkQk+P2e2mv9EPPsRHfnmhprk6oQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uENKnRhz0PikMtscdgxvc3MTtApupbFoo1r2uq1XBJ/omrvDF3z
	4jaCKHiXg33S2ulnNmMW+z7WTZD1I3ugqFS3EDLROPFnUAgKq1NCII2d
X-Gm-Gg: AZFdTZcugoKmju1pxydsJlrXIyXxmg8PTbGI5uYOA1xqmaFTzU1gIJJPfPC3SZa7yHv
	W8x3j5JWNFozkkn8sk2+0If/8pXiIUSGaNnJkFO3/rjF6XVq8/e5m6EGXuj37CqSaJJEDP8esXp
	0gyEebZAeeQ5u5EX88g1CxzNTmaLvs/C1ukYVdRpJisd6oPCs70mbe46FmXOngRrSwREMFvCbHF
	dlzOH24V0zaQU78XDQKFP8Wsc4RdRqlLyKV0EIAx68OhEvMfaAtO2qNqouVOw0tHeTTv3AvHA9b
	OsTDWXjS0fX4bjXfoQdyDHQwXAbzKFQvj9XKCdbCHwGbuatRyBHMQDFer4CF+zzxLOHQwcYVlvn
	4KUX6u9+peJgF9lfavN9i++2QHM4aZIBbr8ZsWaWUsaD8EewPodchyFjYjDlEzGZVT8KYsaD3PG
	ZKHy/EF9V/w4WgUessNCQuWi6fQFKD1AZh7kuUNntBrm3ADCEvoASRkb0az6zZs2CFnU6/Fh1fA
	b1HSxXB6nT3Znu7RQxFPHz1O9HL4tkEKdIeSR5HWasEddjfkw2hJpbNCaA1xLQM2GiFZcCzBVj2
	FRoxQC4DCF5WJodXJsmc7HUh8A7EvU1RtvhcbTx4Qb9Pnp7004MEKXQ0PJhW6nqBTK4pSn6ksMx
	mMG05kHCyn8mY05yWDjXnShOxuWvP4tJj+7oB6FmjqdhjM4R4Xj4mYzFF1pNIrn2GNdMNO+hO7Y
	4K82bikaYcvpSBpfAueDsnqTfI
X-Received: by 2002:a05:6a20:4328:b0:42f:c198:b9d with SMTP id adf61e73a8af0-430de001c90mr24391638637.51.1798648291980;
        Wed, 30 Dec 2026 08:31:31 -0800 (PST)
Received: from localhost.itotolink.net ([42.117.110.163])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce47a0ecf04sm7590768a12.28.2026.12.30.08.31.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:31:31 -0800 (PST)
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
Subject: [PATCH v3 1/2] KEYS: limit the number of links a nested keyring search looks at
Date: Wed, 30 Dec 2026 23:31:01 +0700
Message-ID: <20261230163102.1899-2-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230163102.1899-1-ihopenre@gmail.com>
References: <20261230163102.1899-1-ihopenre@gmail.com>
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

