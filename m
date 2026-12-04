Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373484;
	b=a79AjLHoYUZk4L5IUW7fgVkN3ovV6oOuSJU3qMZbelUCSY7FT6JWhW1heS2LMyboPxE/
	 wmcvAZPFflwVqZnFNsOkD2Nbaa9pgnZaIXvdtOZYP0fzCoDdbKdmB922ItXR1D5qG9LJm
	 7CuOtQWD5p0/Kef70/2OrzIQSbL9HHdp5oV3RudvScYVS1ry3OMxyeSxZMcivdwghgPFW
	 gVKa/vYcEB0ccfPkZf1UpD6BibiOczrSSsWxgDoqlZCDdpAhwxSYY6iBm3UqT3YTEcmvO
	 TUW6XVEcc+gkRRUtwLBjx14/09W4YVobzYtR2y8hM3MuIVjggI91tQ2r9bmxJa1eKWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=wLKIqXKZfTWBQoQ8z90VFc6RnJqcD+DU94fiMNdSKWk=;
	b=G4xycO4Pn11XjOlzSWzbeD2sht39yNdMIngqStPUcIRk9v9ngpOwjEsGpv2Avl1TGzs5
	 TPRi/TN2izo9pKK2MfWTePu0BU2Z4ZPQU9iCU6pveZ8lcFTyk5ND7l1635AvAQ3G5fxFm
	 znD29x26vX0f8PWpeAKxb9cC30eOTyH5mZtR+VpN1nSJ0UIYNnxhZTB3hCTjpBBAG4+5p
	 6BPmtSU9a5wwIuTsvg/EdxS2GFY1+yySZuiinwvDGaCtcHftrTaJPs2nAZn9Cx/hs/D7x
	 UyiVwR2CPPKIOIqgceOsHoyKcaRn2MYw7HxRqm6zg/RP882nbh6aRfxARbqOdKUyxHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=CCqUmjX8;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BA0460A2613
	for <keyrings@vger.kernel.org>; Fri,  4 Dec 2026 08:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BA0460A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=CCqUmjX8
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4b467581b98so4750425e9.0
        for <keyrings@vger.kernel.org>; Fri, 04 Dec 2026 00:37:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796373478; x=1796978278; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wLKIqXKZfTWBQoQ8z90VFc6RnJqcD+DU94fiMNdSKWk=;
        b=CCqUmjX8rBN79NvnsMIYFPtw8wlMfsA6j8iydaz6tnBLABv+3Ea2oSG5yup0VUoFOr
         bHYnP7lmoVKAjFwiI/77ZcuOsCqrg5u4bmvObpbgOeell6WJ8pPom+q0PIwk/m6vOh5z
         0sFKw//KASM9f4bhAnlvefR/AmttQKKGx4T1d3K/UOcy+g0dDjj2gLCzIiO7cg/eHoyC
         O4ll5ENmCCbPgvvbGHlDoLTNLDdbahvzgEn4fQzXaDhz5kbAq9FObttRrPjnRWm9DL09
         gjeM8hwNvoLlNEplymGShNDn4ufnEfueI+OFKXuTdd2/eHTFX2V7OFNFWEJkECaQEFOW
         m+Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373478; x=1796978278;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wLKIqXKZfTWBQoQ8z90VFc6RnJqcD+DU94fiMNdSKWk=;
        b=OVeDlqIYIMm/2TFoiaBqk1qxsv+DO9j8TLZMqix4OCmT20e1e3b0Doq2I8LWg6bcKv
         c6iawM8KdOP8/qCOiLG92epQkI41i6EM0u9XboB+rokybtsqfPqdJIhnDGwFgXUhZmxV
         rGRS9CItQLoRK8o+fCe2qFSMpGJgko1ddY26kDkx/RheaJpS/JTfvk7DxM8iyQH8aNCu
         HR2bm/peJvX2gCAYv5aRivgFObyMJsdxmP/g4k+rFsGQuYJnAF/zjdU7UHz72mVV0F/S
         d9OhFVT8QJQuVVmR94RA/Tv1tXDy2Z/sy+NZC64qOcHfPd7n28XQrxYVeaFHleGYyoXH
         yDiQ==
X-Forwarded-Encrypted: i=1; AL+hErHzslWK5utSH8Rpc+M11gp1FCyKfItJrGapdV05LYTMOU/OoXe2qkgv0d0BRjxjRW+oIJmof62JpQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+i/DO14O4FWH/4xN80cbTX4l8V70Hq54WMWfPdJnVT8vzK83xh
	W2Ht2jVpWrCviQW80/grIoLY02ClTvoQl2pw8G7FSIWDTUphOWOqLHsKteWfi9MYG8U=
X-Gm-Gg: AZFdTZc8msfv/2A6S7zdO/N4YB9CRDMkC71xi1BzlLZNxGpyzvX4a5EUp3EF7hZ6evG
	OozSYvYYVxOXEsHk6Usu5zbxpsoo90zCM3xjWidrf3j+L1obiHxxSu+4hnMhlhdjkoJswVznc1A
	IAajsDP+kMNHIPBRdPkq8hgxZjz8oqzyCDzqZGlMQrnpsaYKwwn+KRFilFVzdJdIJBZv6fF7m0J
	aHjaQCQuKF0/e3/axs+daR215KMKBQc8+u3k9mHCs7rFmP8rdpp8TetKjfwE39Pgs1sB7M4nSHE
	neSrNyvx3tIggW/XBgG0H3fy8Bpgd/Tx1jBgRrMiTRZWebUH/DweCmjgfgH9xCqxVlKXTZWXG7Q
	LROsqgr6tD8BEuQF6H2fI4ffgdylpoGEFpVdH4yVnWtg0Yk1fnjPwMA3ZEOU4r01q5Wh1xMS1uH
	ozRlrNRqT1jwuOcWGLIYzt2hS9yFYdkxP4Cv0RbPOisW1wM/2QbXzT21Y0sYmUjpk8qIdl3ztlr
	I8Tmqr5nHpUunyz6LVY/G7WqLsMnSQ4mPKebnPLsiriQxM58Rf6eioad2GuyxhXszpc0n0ybUa7
	OfVOgn+cPbnD2HmOWWgvglZE/PceE04jKHQrtzrn
X-Received: by 2002:a05:600c:848d:b0:4bb:6947:3e1d with SMTP id 5b1f17b1804b1-4bbeb8eb88amr18559075e9.20.1796373477704;
        Fri, 04 Dec 2026 00:37:57 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm132608255e9.1.2026.12.04.00.37.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:37:57 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:37:40 +0300
Subject: [PATCH 4/4] crypto: asymmetric_keys - Print the correct offset in
 a debug message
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
Message-Id: <20261204-crypto_trivial-v1-4-9e0865f6d9ff@pereq.eu>
References: <20261204-crypto_trivial-v1-0-9e0865f6d9ff@pereq.eu>
In-Reply-To: <20261204-crypto_trivial-v1-0-9e0865f6d9ff@pereq.eu>
To: Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Joy Latten <latten@austin.ibm.com>, 
 David Howells <dhowells@redhat.com>, Robbie Harwood <rharwood@redhat.com>, 
 Vivek Goyal <vgoyal@redhat.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-crypto@vger.kernel.org, keyrings@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

This debug message prints the wrong offset:

Old: PKCS7: Cert began with tag 04 at 259674912
New: PKCS7: Cert began with tag 04 at 52

Fixes: 2e3fadbf730f ("PKCS#7: Implement a parser [RFC 2315]")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 crypto/asymmetric_keys/pkcs7_parser.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/crypto/asymmetric_keys/pkcs7_parser.c b/crypto/asymmetric_keys/pkcs7_parser.c
index 7f00e45a33cf..c5dd638a50fe 100644
--- a/crypto/asymmetric_keys/pkcs7_parser.c
+++ b/crypto/asymmetric_keys/pkcs7_parser.c
@@ -445,7 +445,7 @@ int pkcs7_extract_cert(void *context, size_t hdrlen,
 
 	if (tag != ((ASN1_UNIV << 6) | ASN1_CONS_BIT | ASN1_SEQ)) {
 		pr_debug("Cert began with tag %02x at %lu\n",
-			 tag, (unsigned long)ctx - ctx->data);
+			 tag, (unsigned long)value - ctx->data);
 		return -EBADMSG;
 	}
 

-- 
2.53.0

