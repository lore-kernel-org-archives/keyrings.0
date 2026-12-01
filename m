Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113374;
	b=Mk9mwhQY/JJ05BjVnOgnZtGsFpKegePAIH4oHV20j82hhrBK3lkbqgj9RADePXE/NgPZ
	 JApeMLS86yACZgvItQQgbd9xROrdRlU+d4N2niRM7RzVlQYiAuxUEmnc6xVYInPF6HcYt
	 +nNaPTWGNimoqyeDMpTM9jUlklpr8bVCRfBOPFE3dxjbH4sYKsm+LcvZX2x1r4yrzbGBk
	 2LsD0iwHJcjAaY9eUeEj8/oOZzwjaGglfZ9FZALu1+ufYggojY6x3/QmAoyfKLtg+hhZG
	 slxxqF3FkqcOhqDJ7WwFrGvFq4DxFb+bRxcIidv9N2ckSyhN0IWKO8+uPjWkRKW4w+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7m6dh5QWdWIU4+6oHmTHrPmQyuPEzwIaE0piE29Xx/4=;
	b=Lwt3whYmRjFkJnKaoBWo6qC17ON7jaydvOb94ngKEtLyaIfNCRTn2JsCkRxv4y0m2ZOs
	 khALpCkyTm8BHkZ889Fgkcz/vdgZJXSx88g0aayCbz3F4Bl/yjda3zqjf08Bwf5P7oenv
	 36Z39mcg1faHwO4xnjnIOuD8n/IXVPjDFTxjutewXx2+KzTkkBJ4AfeRby1j2cUfUyxXE
	 A0O64AgI9wFWBpwJVVfOPAcMWqK4LBEKv4+IiLtUiEj6d7HQQdXj66CIMusJdUcB2OLZw
	 hjFo8v76gwfRt7rsT5bJdZhlGrlji8VVVcb0fH+IwDcF7oIANvlF9mqpV+ruK5z43xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Aqkm1aLb;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2C1606A33E
	for <keyrings@vger.kernel.org>; Tue,  1 Dec 2026 08:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB2C1606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Aqkm1aLb
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso10197547f8f.2
        for <keyrings@vger.kernel.org>; Tue, 01 Dec 2026 00:22:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796113372; x=1796718172; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7m6dh5QWdWIU4+6oHmTHrPmQyuPEzwIaE0piE29Xx/4=;
        b=Aqkm1aLbtbdxUaGKjpZDHmsxW6sRA2NlMkK65dIx+6MWm6zShaegnv1cqTMg40rPOL
         M2CvobrzMH+Ji1ChSsdNpNiFb1O+X+f3PxC8HDPcPHKW3iC13Gj5vNBh4qLFHGMl+PzQ
         7zEeleQ/RKAtZwu2i/fQkE7cIURtodYqPLX5hwkYy92HUumBiUo8F6sEOuvd/AeYF6Go
         FSzD4UuaxFfPH1AtsoM3eUm2PyWlHLHglYnp1i8sXKFcem/at/42ayQ1Uvrd0bBKDLiq
         uafBRc7chDVqAA5qcgfcJyy+1i6fGsKRSoBTMjNjM+NzpGcI0nB2A++AUPO+6eD6kiHT
         sDYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113372; x=1796718172;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7m6dh5QWdWIU4+6oHmTHrPmQyuPEzwIaE0piE29Xx/4=;
        b=m9CGruZCaSBMZVcPXFGxCAr8+352l53T7jXxNx7T2HG13aQ9z5jWL4A8+O5UduQ280
         Tg79e/3o5QoC/1w+xPEmhghq+z79bKP7z9OBkUpw1CMVxPEzHOOJ8T4uSR2PaZVqDjQN
         0l9KzJmZ4BH8uDxbvIAzALL8f6TWmABWpcdR7RzYBqiVnBzp0yOAt3aBHcRb6rBNjY/S
         c8354TXMMVQtFvNe5rqjgmwkguuIreGOV4ZL3LXwQdFSYzabQVDexk8xDmz2DoPF6QNo
         r55JdQHhLiUmVEKX1aenU21ojpCcMfMwFCh9Akp5hfxGIwFB91EfX0OcPeb3xTy/tMtv
         4A/w==
X-Forwarded-Encrypted: i=1; AL+hErGJ1WqSBJnj6NJFrPzGSa8VpQPiqru2ZZFICU9UYLC9Hg7r4CLuhKWItHpPacqDr/FYOypexuif0Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z/ecJQL6XwtqY/44c8UYKegKDANS6/C9U3C4wmnjl5Zt60XqbIE
	JM8vEQ1FxR3HRWr8YS/qWf/xCwe7DkMEwH1eFxL+OGcteO+OXh0XJtvbQy9uNzxZSNo=
X-Gm-Gg: AZFdTZfWweMd3aCad6cCFPh1j0HacIvN7J3GPcSds739nT8rHjk0FV0vAcVR341BcYv
	uq77Z13Wa20qynRQCT273+7DS///uEcM5qwR1VFhc2aTQ8L9JXYnnmt8AtbLtn+20FXi+fBgvgm
	qqfYhvVuCy8/Q6FQ+kFMHNFR+hC2ps4vJuKMIbV0NANZDTS4I7GbkvQ3FGGnOSFl83H8Wv1659J
	ILZlouzaPkdBKJVMvmCyp0lvDMXmNSNQSxtryRlUKO2STsqshvgy3az6knoXNfznR+xW2VM6Wyc
	Q4Jkio5T2hWOdcZuYxdzLgwL8N+KnodkuCzcwRGuoR67A/jLWsJ9IA3cEPTjG4NBabvteFALJNp
	FBpDXBh+k6XG06Jm9HxRGnx8rnmgpKGSelKbFRNIXLAy8WWABWjiooRO7HmPyVA8KnvoA2yX410
	MzlSjl8lZjmYCZ6u/id389jMhfMnYI7QOe/ZX7sKHc2GdUwwr77LQZ/LaeyWPfIMPYBrPabSz1X
	TINaEFc5AIKSwyueszR38lHxH6m/oMDVF7Z5g6DoEYANp1pOxlBrd/DxIMA3eOYEow9QV9pEojr
	1Xbga1CWwDwej2l/KAM=
X-Received: by 2002:a05:600c:154c:b0:4a2:729:f7ce with SMTP id 5b1f17b1804b1-4bb8881c378mr726682115e9.8.1796113371999;
        Tue, 01 Dec 2026 00:22:51 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906640a2sm606230385e9.0.2026.12.01.00.22.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:22:51 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Tue, 01 Dec 2026 11:22:31 +0300
Subject: [PATCH 5/5] pkcs7: Fix support for subjectKeyIdentifier signers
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
Message-Id: <20261201-pkcs7-v1-5-ace9edcd1a53@pereq.eu>
References: <20261201-pkcs7-v1-0-ace9edcd1a53@pereq.eu>
In-Reply-To: <20261201-pkcs7-v1-0-ace9edcd1a53@pereq.eu>
To: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, 
 Ignat Korchagin <ignat@linux.win>, Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 David Woodhouse <dwmw2@infradead.org>, Jarkko Sakkinen <jarkko@kernel.org>, 
 Eric Snowberg <eric.snowberg@oracle.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

A version 3 SignerInfo names its signer's certificate by
subjectKeyIdentifier (the ->skid) instead of by issuer and serial number,
but pkcs7_find_key() only checks the ->id.

If the key is in the trusted key ring then the /* As a last resort, see
if we have a trusted public key that matches the signed info directly. */
fallback code in pkcs7_validate_trust_one() will find the correct key.
But intermediate keys are rejected.

Compare the identifier with x509->skid as well.

Fixes: 60d65cacd7c2 ("PKCS#7: Support CMS messages also [RFC5652]")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 crypto/asymmetric_keys/pkcs7_verify.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/crypto/asymmetric_keys/pkcs7_verify.c b/crypto/asymmetric_keys/pkcs7_verify.c
index 474e2c1ae21b..dc9b69478a52 100644
--- a/crypto/asymmetric_keys/pkcs7_verify.c
+++ b/crypto/asymmetric_keys/pkcs7_verify.c
@@ -187,7 +187,8 @@ static int pkcs7_find_key(struct pkcs7_message *pkcs7,
 		 * PKCS#7 message - but I can't be 100% sure of that.  It's
 		 * possible this will need element-by-element comparison.
 		 */
-		if (!asymmetric_key_id_same(x509->id, sinfo->sig->auth_ids[0]))
+		if (!asymmetric_key_id_same(x509->id, sinfo->sig->auth_ids[0]) &&
+		    !asymmetric_key_id_same(x509->skid, sinfo->sig->auth_ids[0]))
 			continue;
 		pr_devel("Sig %u: Found cert serial match X.509[%u]\n",
 			 sinfo->index, certix);

-- 
2.53.0

