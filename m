Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373477;
	b=CrCFJRPOzuqoAVGG3U07a6QBEhe13jAs4g7NlBHTk8z5mFAjcMlYHIZvMltSoHj7slA9
	 imfppgTh0ZasEzouZX+fBVWOaUcbfCVDaGsLLFf8f5uoNGirWb3OxWiwHTdLjJPuz+IZJ
	 jnoqb24+SgFB1HIbgYO6vLmp72GnIszLC1a2wThf3qAMmAYinkrel+a/SciK3SQzD29Xz
	 Bn2U0Tcu3N6BpVwqSaNIJnxV98CtKI+qoVVVH+apwBG5SIB7QjxbqAPvbWzr1Y1NA1+QB
	 4vWyfp/VcPCLw/LVttpESyJDNgZwVT+PYZHw65xoJsn0nlqqjjpWWsK1UrlGaw2JzSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Whg2IBp4eUlPF3EDvLpAstiio1ifHqFIlwsvTFjjUzk=;
	b=xOxCE/DWkiw+UXQvjNKaJa7LQPrJW+3TVek7yGRqA9Td3NtYKX7b6QmVbnlNU1HOESSJ
	 S6acc4X7V/bGaztMhY2g7DeejF90qLP3ttDHfMLg+2Cp+CEAocD9tPSfThVcCDB5m3d+C
	 UY0u5GNMPQ2gfmW7YHw5Ix4sDtIBTWI+Z+TDqCtLuszEpSHMcXfZ9onstrSQkB3xi2o76
	 hcrDtTnswFymIk7UkrLbDgbGfih3ZMBmJa1TC73uRkdcAaKGGFr9A2L/YJutHVkEIe7qg
	 m4tH368ZBWS1yj3nSHlhB14G+S7Jc3vvV/i1miwuXtvtuov6CO8QGCTfUwSTFtJtUKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=G0QPoPju;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68912606A6A9
	for <keyrings@vger.kernel.org>; Fri,  4 Dec 2026 08:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68912606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=G0QPoPju
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso5122505e9.3
        for <keyrings@vger.kernel.org>; Fri, 04 Dec 2026 00:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796373475; x=1796978275; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Whg2IBp4eUlPF3EDvLpAstiio1ifHqFIlwsvTFjjUzk=;
        b=G0QPoPjuKyUA3bxh7tYNpoBr8RqZcwZIetSPKh2vqoL+CuuktJrCv820ceqUWI32I0
         F++YHuYoe8Fy2v/GEA3t2aKJT3Wa0Uyqx2o+N5w5KyzQdFqwdSpxMRD7huMY1IVIKeZ0
         s+C6/EwKIkIhgdAI5RCjxWBX7Lqfp8oj2q1I6Q9HO8SYV0JuRkhTA15IQL0/VHnI4gqc
         PX2JUoBrKKi5BDFMZ9Nyi5i9VEbAOBwAc7oPVTwg/ers6auSH8yBCix6lxg6O/leVAl7
         Rg0BwipjlO3e3XC+MCBlPlzOZpathWercLqJ6S2orvz1kd4rH8xZCq5okWhuBAhOH8jr
         aTYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373475; x=1796978275;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Whg2IBp4eUlPF3EDvLpAstiio1ifHqFIlwsvTFjjUzk=;
        b=DEEniPGlg9ubXDAQ6GU+NrZlFWTosvu53TF+sQHoo+02zeI9xTfMry3cc/FThgPsa5
         +XXRLreKd9ZDC43lXLI2ZD4Z0T0pBMsmsRbncZgSPCBWeIsA940P+GhWhcWC2B41Oi6Q
         jatlvCf0R8K1YGwH39EcAg3ncD4rnD7UnIpKjfWQayiYACUp8ln23xuUo1cFkl3tLEkI
         5nCm9RWcBaIkVQRJJjJG4e4cpc25qh/TE2JvHiyThrR8GpCmOcxUg4uhcCDarkA6sHjz
         OVSPvfDP4EuJKO/J8CzzzVP1JtgHkbeW8jXIERsSTA4siajVjEFRu1IIn4dyntNQHptf
         jqzg==
X-Forwarded-Encrypted: i=1; AL+hErGR0d/QAO8EH+8D01N4HPmkZ4sr2gGJkvH5r5zeeJ+Uf7EGjAsGBbyLNte/v40RwhagxfjJ/jOMuQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+7wGoT/pY1zXmVECt2WmkqfAWeauF7+TBIqO0flXARwHMyb0Pd
	mZqjczQhSMCs/zMdKL/mVxjzFZDbFISrMl+orASo8WMJ++xJ5v0BVx2LXE7qO5dn8rU=
X-Gm-Gg: AZFdTZdHcjx+8Rdp/g9gH21B63W0D6D/1vZvFCbhhJUxHO+Yc2eUbR2pTlbjgu0Mv5d
	mYjjKxxqI+yALtSwz4WiYI26DwpB2HJP2BzK16EEnOGDoGoqxXe25HDAZFdUzkuFJ+08x5CU/tv
	mPhuFWQ7g1lBqf/ejnD7Ha8BXao1JyZe7PRoGtB3POq9xIU6QQrIwlfZGl4eMm4RHzvzd1hZ76Q
	q71G1LdX60wTrnXeg5jDKhH9guNtUdGRFWwfFN2gH19h2cizhCkN+U0sYD69YqrRG9ohfvyT5sL
	PQOqwK2i+tYfcPirpYW1wAWLoDlAPKKNqoinM/QZ70wlsDot/Zc1tZWGG7bia+CChNnaZPU5YOe
	/ywGe/GWCcKhHzhbSQtrh1KFPJwGjRKOXS9LHt+kPSsots7z+QqpzCvUmd0pEliP9Pk9s+ZN64s
	236w8EyY+/k114X6oL1CSuBYEVq6GYV7Zy+yq0tbfI/pGopBMz302IZJqNizX927uLzpYBa2AAP
	N1lihQHxsstAQPfxcdrGSfxzZzGVd0+q2gi8cmw5f2HjDjHCCAhsEI7bdaqYihzS3XuUzHLvirC
	vuiyCoNl03/soryVp1TbJaAeTxsxV+vzSP0aLiL/
X-Received: by 2002:a05:600c:4505:b0:4a6:eca1:7d5c with SMTP id 5b1f17b1804b1-4bbeb8d54b0mr23364695e9.32.1796373474917;
        Fri, 04 Dec 2026 00:37:54 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6f0085sm27780055e9.4.2026.12.04.00.37.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:37:54 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:37:39 +0300
Subject: [PATCH 3/4] crypto: asymmetric_keys - Fix warning in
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
Message-Id: <20261204-crypto_trivial-v1-3-9e0865f6d9ff@pereq.eu>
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

