Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071052;
	b=fTEHrFsEHQZWtR1YvwkgC8xihYiFTCNAq08KxCa5wos7GI6k6YiGRnODkYHQ8Ra93dsP
	 rvE6yp2EI0rGt5aCEwlBHOHqFiVlbiidpQtuWSzLISn+kueXefm3YjtG2D0kEDBo530iP
	 tK44bwmyBqAKUasxdoB2NQQPDpdmhmrKxYuT9xDNXVMlyuu+65nLQ54+wdPesWuQmPsCN
	 noX48LgFlNlm8GjINSdYLJidfN6yOp3soDo4NTdxtymAlZCmu0tvpflkXbGFAdn/Ps4cS
	 pI75l/alJ/Y8uks9yv71cLLJLUHQD+7FzFt8GwjKon348RXLYLcrwMWGYfnYkC0+RCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=LELbAojVKc0RcIJLfTD1OJKNppvhVwsENilLDurVutc=;
	b=rTQ2IaYsqYvmQzvDaX/3+XrrxORlKfEQDV/YzQmzX1XvUMRV4Mk+n+X9KH/XI1eAGX9H
	 GsnRX3RAUXWQVBdH9X9JhIMjzBQAbyGnQeE4QPAkuQVuh8knja+ZinZjItaDjtTTFopb4
	 gMX2MmGxFGFP62hzk8Klp09qjqAs8SQQYk09AToIlcPOuE5aUqgv7oo9Kvb7oS8k0qjCb
	 WvKSEu1m4BT2RFQHv5OcuYggOGhQ7HcQOzooyFiXa07dBgn5HBrvR3hJGxnXlj7LlUMw1
	 KFCW944AUlvTp7Kpn1WhJbsJIaKJEx87zEp2vWyChDHJhK/roTuYTqbGbjNjV/WVz3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=GeVtgjWw;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E068606A335
	for <keyrings@vger.kernel.org>; Sat, 12 Dec 2026 10:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E068606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=GeVtgjWw
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc368896a1so1351795e9.0
        for <keyrings@vger.kernel.org>; Sat, 12 Dec 2026 02:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797071050; x=1797675850; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LELbAojVKc0RcIJLfTD1OJKNppvhVwsENilLDurVutc=;
        b=GeVtgjWwwbuK+KGgFYpxdykkh2GUuQ8fbL0vHUP3AoXs9gc1Pt1Ly/aCiOCy1s2uNs
         xLA+jHWIkC1Ba6USsEk5Eozo8o7CT4A8wAhkpKe0zfxnx+GvZ0J03i72ZQcNcVz649V/
         pcDFwSTfdEtG1VOyDdufb5jy/BT2xN9wdXHKEZoLRSAZiJG5WwDX3nv2YSeCetADZEjd
         hWGi03qDxprV+0pw52KxoFqWrRevF7lMF2Z2Fk+VarWjOKeCV7IX93USLkYl3wVJ3w78
         Ng8VHvFSqGVjqJVv8nFKpwZYJXmUBZHyKIUyNSWyzo3GO9nv8VCYcin7P2Z7hBljuhwh
         /uCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071050; x=1797675850;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LELbAojVKc0RcIJLfTD1OJKNppvhVwsENilLDurVutc=;
        b=bRpwPNZKWNyYl9BG+giZvQuoWYL13+arb536TpEn+cq/6TyuouJD88hx0dhDiEbBdz
         RmU/ZiKzgElu8HEZhsAeKHNwHe0d0QvMu1QqNjA1rn5o70Q/QG+a1LJNYGXxJ2tE0uXk
         4YQSvbzB31CGcRiDEOkUiXVBcfbDJju+i2X/F6igkY9+Nv+AOCtG9cU7/ccf+dpZUOD+
         xQqYKzK3GJh0BjOlqWoip36VIHviRQhy626Et36P02fVsVGh8pbUJ2Q9x9a1FzfiDgaN
         TGtMBMtSoJj4nnw7gPd+KwOqavcOXBShQYUXCHN7EJNWEq5dyvJDedZKLURZv4myLHue
         Qkxw==
X-Forwarded-Encrypted: i=1; AL+hErHszv5uOP9X3ETrCqNg96mQcyLdoCNAR+3fKkGEF1ok5wHtATMIXJFVlF1kfWuiQLbAfcMlrsaDpQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8HWu+fQ4EXFI+NTEejwYQywIJyA5aJh3X4HItWLkfYpHh8VKyY
	PW1QH/mOgHdbgnTSsIrQs2oYYrizQFQ1CbztwcrWRyGEXu5aBrpzDZOs8ISdwGF7W+g=
X-Gm-Gg: AZFdTZfcliO1zMhiJV58HS1Vx8/aopnKeVBQvjENZjdhy5GcZy0vxwhv2oOTIyZnXU+
	Jp47XvPz7xowDGbP3coXsoY/UKJJdk5/JQkl4hGD+0xqNakt8zk5tLjYWpXRHv67gPFyoDYv6uu
	Vu+HZn0kp2MK7mM6+hDPSZDP4h1NlNbPSroIJnx98b5TJ+km2ExmnPI2WLrzWYKgBZ+rCknVggT
	Nf8mal3djEzd7Cyp0wJz55Zwzdumgk1rb27ew73KjPLIo6p83abkRGgpO2Ui0DSCMe/7SmnCRQy
	9OGeAvyzScMW8Ydj3oMj8chHoZvrc8w5k3QHLqrd0WNT1sv9UGD5/ChvAbmPdKoO+RKVeyhk+rJ
	qrtZUr/cGswkPVFR1QhTx+/8zPOHgof7LHHmUh8XEbSwLsukMqjE+l2aFJ5V4fajlWCah2Ny8bD
	MoeyvGf541MO3lNjDewi9iSDYTbzOhR2fKicnhd3xv7UaZHLTa6iEVbLa+8KuNhg4sVa34yxPoJ
	ey0xp4vzh/y4uFWz/E84hNsSosoIxAABl0hFUTkyqAF6RvTXBf+LvdWRDghyb81m8/eZtYfexzC
	YqfVkHJCkiYRmP6K5qrk
X-Received: by 2002:a05:600c:3111:b0:4bc:287e:65fc with SMTP id 5b1f17b1804b1-4bc34d53c0fmr22880085e9.27.1797071050388;
        Sat, 12 Dec 2026 02:24:10 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4b80e4sm109232625e9.12.2026.12.12.02.24.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:24:10 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Sat, 12 Dec 2026 13:24:01 +0300
Subject: [PATCH v2 1/4] crypto: rsassa-pkcs1 - Fix check for no hash prefix
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-crypto_trivial_v2-v2-1-5102e0810380@pereq.eu>
References: <20261212-crypto_trivial_v2-v2-0-5102e0810380@pereq.eu>
In-Reply-To: <20261212-crypto_trivial_v2-v2-0-5102e0810380@pereq.eu>
To: Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 David Howells <dhowells@redhat.com>, Vivek Goyal <vgoyal@redhat.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-crypto@vger.kernel.org, keyrings@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

The test:

	if (p->data == hash_prefix_none)
		return false;

is supposed to test if we don't have a hash prefix.  However it
doesn't work since hash_prefix_none[] is a zero length array and the
compiler puts it next to something else.  Where it goes exactly
depends on the compiler and the features.  But, for example, if you
are using GCC with the -fno-toplevel-reorder it will be the same
address as hash_prefix_md5[] and md5 hashes accidentally return early.

Test for if "p->size" instead.

We still verify the whole digest so this doesn't have any real security
impact.

Fixes: a03a728e377a ("crypto: rsassa-pkcs1 - Reinstate support for legacy protocols")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 crypto/rsassa-pkcs1.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/crypto/rsassa-pkcs1.c b/crypto/rsassa-pkcs1.c
index 39137476ce81..fc91afbc7fee 100644
--- a/crypto/rsassa-pkcs1.c
+++ b/crypto/rsassa-pkcs1.c
@@ -130,7 +130,7 @@ static bool rsassa_pkcs1_invalid_hash_len(unsigned int len,
 	 * do not prepend a Full Hash Prefix to the hash.  In that case,
 	 * the size of the Full Hash Prefix is zero.
 	 */
-	if (p->data == hash_prefix_none)
+	if (!p->size)
 		return false;
 
 	/*

-- 
2.53.0

