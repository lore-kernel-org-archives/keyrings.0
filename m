Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071058;
	b=nP0/Tzb/wSaqAHF85VOMVvcdjTEmkmN7A3V/F1Ct+ZrlYUpeaWiQl1JhAW/MHNHBCu35
	 4KqU3abGaO4HsDU+StHvcXV9PYLFElnmTnkFI+w0aFYlCuNI2t4PrJeBxV9kaFywV2lOh
	 bFrrduVOAk0A/9eNPEHe6Q/KE280IfowZA6Bh1i5cYv1CX1q897BIQaE9rGTW6RcIuvAV
	 uviwmXOWSOQmE0mumyN9RT+x1p7JYePI7DVG1dDiDoH0G5wQ4JhD+2gqb0YBKtyMUKb6M
	 80Lx1XpdA3KvBZu3JiK+/oreIhPNH/iria/poKMwlWSHsDpLFESnYzSMw9PclXU5beA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Whg2IBp4eUlPF3EDvLpAstiio1ifHqFIlwsvTFjjUzk=;
	b=SYBgibMw6YOg8ZPDUNqzuLhJ3RJI86PSQsQHL8maiCUMSjWPrGVgJwq8X4+AhhI6HUFI
	 8X+5bdbERNzvVJn0zM/6F+7F7Yhn35Sf4iPUWLg0tlywBTPNxAAUR85aiUxAXgNi7XVuD
	 cDdpl4hk4hKEdTPhp06pp1Rz3YsPh4ez168Jf9VsdLPd29gxebMjBoKyO4Rfyb4WcZ111
	 02Be6wfgjDTX81kFFCppVowciu2gpqTWmoSU4DENlbiLKBPGE48iyy6BwcZ+XQaYgR4O7
	 N8nbqEm64XLFZ9rU4CMAbxwC/uHRRicER6kOR56hPqeNOoaF9cUUOQn/t8N1Qwrrn4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=KGWIZRkY;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A54606A331
	for <keyrings@vger.kernel.org>; Sat, 12 Dec 2026 10:24:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27A54606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=KGWIZRkY
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48dee593f18so1299743f8f.3
        for <keyrings@vger.kernel.org>; Sat, 12 Dec 2026 02:24:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797071056; x=1797675856; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Whg2IBp4eUlPF3EDvLpAstiio1ifHqFIlwsvTFjjUzk=;
        b=KGWIZRkYwKQL1l1d5k3IIOfyFKJagqbf1C0MQ0riTS6YDrja5Oqb2DFO4G+f11uq4R
         W/rHBEG97zdNfl+DYKi6e5hOrqwCHd8jJdiOuZyOQRRt7cC/i2BzEF7jV9wNRqXPQw9u
         3Y1f534+qSpZdvApWvFHe9Ek41BGvT/55LczMA00VjS7vnjTV5bv26JkHEDg6VnS6FIT
         vRkdSW+ZrofN9Tjoe5xk4RRHRC0e7YWehuMQgZyJaReHAWmUgiPQ88A94ksfQnmhqXZv
         ZCRqOtIdCh6YhhZcaI/2Du1Tei1jGltLoLaQRzTbh43C3ocASOvRuthbcgnmlkEaGBa3
         nxWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071056; x=1797675856;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Whg2IBp4eUlPF3EDvLpAstiio1ifHqFIlwsvTFjjUzk=;
        b=viYsWojZzz73G/273XUj+sabSZUuDMWFI+zQElzFfJpPK4005YJ8rgWpym4yG5lHDz
         eFMC9m7JmeFN12q/mlU0koPMY5JHp8I+onY3GWlARpQKRtw526q5LXU4niONtoferKkt
         TBX3fqjcDypJRoBp02v0BJ4glIApc7h0pU6ZtlH9uC7Tq3rQdxkT/IS+OxBmLm6wL9XL
         5vfDSD7ZLCYOLp7kGSiPztOmTfYogjbf+UMeR+u8+DsIuz2PsIvUyhSnnOA8nnZgztcG
         6yOn7YTLR8LIBHjqW2lJHsytGQJ9Vl2DUNULCaORRIQC3eE5iVjyAtz29RBdd/Q3IFGA
         +m8g==
X-Forwarded-Encrypted: i=1; AL+hErFHtgsSKjqiRipIB2/E0MBx9h1XYUZwcGwsATtd8vWd431wdx1dHDtnAKsVVbgPDEXP3j6UNpJg3w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHgGHnYzMFPSVF5CSZnaXTgQmDes1maGZtnzBSM3p1ZCV7HMAFk
	q/gB2qrOCX5E+Rh/6Ka3UUHvoVarMBFQT+SjsMZMeO3TRG9acBA63Ps4rG9TZPrUxnc=
X-Gm-Gg: AZFdTZfX5ktH4lGd99FH9zaAmVs2pTuvOMJpxMYaNSX4G8oVaq3J0oKzRS7WTtfaqwc
	09hQCg9LHTBdgnTzkmGbvxMM83tW0tto3KJ0b1grF5yQ59CNY6RRvNejuvf4qbzKnPKzmF57ewx
	7uQn9Gl+CmY3sC+WzBzcq2sOs2D/q8giIEAK6p5rKI5nY8ibJx8IDIU0XxRbGAOn7aLcbwx8j60
	TYbd5cMJcrltNSr+NkleLrVF7eXaw6AcV0LvP97rYuwMc6ihhCR/uAvVrR8DE/uf3aXXHTwcHGn
	Xrwa0fMVrlBkJ9gHvCe7bG8tJih2feF05LdeGdGKJCDluVNfruuHyRrJmj7/QH+Bd/iLnaZ+dfH
	ihgHbsi9NTHaliMJQjRHMMZaVHErexuF1LNLxBPRlkSGDPB44bRL5emkJQ/dY1fe4jRUippT+1V
	7yrG1RO6Euv2Fv/mjwAwCtKp1lr5SxLTFtCBW5/hEwtyr1nII9EDDeYWeROEHgpM+7ansujFNuU
	uOGwp9/Kyiwe1sfvfjum+oyWWw/f/CA2i6yQH9lXIm9v4rGZRkg0WiHj35ruwyjYRSOSWtcqHrz
	xKJAgWSujRMTvjIa+4tf
X-Received: by 2002:a05:6000:25c3:b0:4e3:a4e:4370 with SMTP id ffacd0b85a97d-4e558ccabadmr1022656f8f.34.1797071056504;
        Sat, 12 Dec 2026 02:24:16 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e4707d41cfsm5279126f8f.32.2026.12.12.02.24.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:24:16 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Sat, 12 Dec 2026 13:24:03 +0300
Subject: [PATCH v2 3/4] crypto: asymmetric_keys - Fix warning in
 pefile_strip_sig_wrapper()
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
Message-Id: <20261212-crypto_trivial_v2-v2-3-5102e0810380@pereq.eu>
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

The order is reversed so the error message says the smaller number
is larger than the bigger number.  Flip it.

Fixes: 4fc5c74dde69 ("verify_pefile: relax wrapper length check")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 crypto/asymmetric_keys/verify_pefile.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/crypto/asymmetric_keys/verify_pefile.c b/crypto/asymmetric_keys/verify_pefile.c
index 23918e3dfd47..18f5183872a1 100644
--- a/crypto/asymmetric_keys/verify_pefile.c
+++ b/crypto/asymmetric_keys/verify_pefile.c
@@ -148,7 +148,7 @@ static int pefile_strip_sig_wrapper(const void *pebuf,
 	 */
 	if (wrapper.length > ctx->sig_len) {
 		pr_warn("Signature wrapper bigger than sig len (%x > %x)\n",
-			ctx->sig_len, wrapper.length);
+			wrapper.length, ctx->sig_len);
 		return -ELIBBAD;
 	}
 	if (wrapper.length < sizeof(wrapper)) {

-- 
2.53.0

