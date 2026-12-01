Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113367;
	b=D3bN+LVQJ+mJm016R69+Y81IkiCBw5ryQXLKKLj2QEgM1dH6ZUUokZX27oYGBdHE3vYl
	 Z/raU2bLeNdGMqJFAcBaMC38CrElCic032a2gaaFYciCG/eogcXx6QlqpMEp6K8pEmWXQ
	 rOtUI1OpEwLbLFIMObTGLfX1iGx8VWQ+DohkjEoTmBOenDMQSNspjxUCjJsal4PsBrXc+
	 Y/+bKazUZEhcZ2Vab/a+/CIwfBK+7jskTD0HlWYBmMBHFZxjNGXhnIZXj7QZ6Yc6pYrUf
	 QNKPMOtHGJIcdGIq3wwpU6SOKJv75hTaAiAjMyoZWgGSvhhoBjdxmuFL26Phl3accnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=uzMSPF4JkFFcrAkYms9jJgnGWx5OL12fRip30m0BK5o=;
	b=NSvJQUdX4yJSo8faLDDkmtn1N12CZZtVXDNm3rTRMmkjzIToSvHLBt7rO8bqmN50ceh8
	 akzBLZDAXBP2ar6XVfKpdbc9t/LZM/5Y6RFL1AAQKqmFmVn/8CSB5L9bpLh3rNW/wNFHx
	 38f/vvdiEmiA+dbdpTzsLfJm8Kbh2+hPkKAGBBMwjGSHqMUCZS2UCb0Y4YgcT0btqowfq
	 L7RlqnGu0LQxF1NtlThXefXvDU5wkGDMUjKC7fxjBEXPTI11wjgMuGnHhwMK7TeBUudmA
	 EJWf4inNpLjCMbzNUX62Gy9N4V9tlREU3d6Pne1pRtLH4VHBwU4XZdLnMlKjNwCF5cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=hHGyZM9s;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BA23606A325
	for <keyrings@vger.kernel.org>; Tue,  1 Dec 2026 08:22:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BA23606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=hHGyZM9s
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso109396495e9.3
        for <keyrings@vger.kernel.org>; Tue, 01 Dec 2026 00:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796113365; x=1796718165; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uzMSPF4JkFFcrAkYms9jJgnGWx5OL12fRip30m0BK5o=;
        b=hHGyZM9sok8/SwEeNHrDh8kjRlkOVRrcu+iTd93OQeJ4Ni4Tk0VxuqfO1mX1/HlWUJ
         OZHIlun5tTw7tU3Kuvzyu3h0KhWdrS2bxnu6gwiokSQ/krwQgOayHLiFtr8T4DvwC6JM
         c+8CI9XeZ8wiwZqC47acm8lajCROnMq5IlZpMc64IqYyz4KKR8AUo0OTdU8RMPDkHKQX
         ZtvihtkORnhsstFa5PEaP+itJAKVIo5tTVCwrEGeS660/j1k25HvwYXU2YO8EVYd3kGb
         tpcf3zw0oPLPj3mb4lKSIYNpZemgJ0viFxb2hEal0UOU4u3FXnbynqs6rXh9uXxur4Hv
         Io0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113365; x=1796718165;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uzMSPF4JkFFcrAkYms9jJgnGWx5OL12fRip30m0BK5o=;
        b=dPVT8bs6E7h4vmOpywZcItZv5ivYS4brVZrq0Nx9d6TN8hqvs3MuwClzpgDNPcWTQm
         PUx4UerfyJekkRC0xrEl7HgrbOyfQrNCxmIr097dS5cx3JUHOFuECwttn+L6lmE9SUOK
         KHRac7WVxYAEuXYhYm4h7W9ssHNkTTe8kWd0R+rymzBQ+R1vmeXs1HRqNbHzkUkWP1xI
         MgEQV8xaq4HkjQvrjL4tg407aNl/ji0GORhH/R6CxYdINN4olOv0o9v+PwyxcyTQ6oUt
         HhvkDyEu/YUlaqFQbtxoAfPZNQFvVLjdeFsFNt6Ro+gkoU7uavI3ObUwXiW9Iv01/V5F
         pGDA==
X-Forwarded-Encrypted: i=1; AL+hErHBiZ3p79tSSC2spMZgbPJkCGTmI6fKxcDcVWytyNyR1MdJYYAa1A6rYMiIna9Cj9etNoFG0Rai6w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9DC+xL+CUu9cR53vQJqU8fHt2ebrBEgudMctbaDdATJemoJ89B
	PiggBIhlpHnKiEF1YKnu5GJp1mmVu6kbyZOhgBiULCrjcivK0NCb4FwObc6NgRv0SdY=
X-Gm-Gg: AZFdTZd0aelGdWI70lEa6vLtlm7NDNDIA7wpnPPBc3Lwht5ol9OqfwR/gwWSHb1PPW8
	junnJAZAt/2/VYVNmsOfcGYiUzN1kR4wNEmlntktF6JAo3TvAJi5eKzoDv/d8G1a/zKMQZQcJ5M
	/sWWQYcSIQGXnx8aI4TmeUV7O7teIr0dXam1mb/zmOEywUTDhNA820Q1Omc3DAFVN99Raye5Mv3
	J/y80Kw8jYWcGen0zBu6XQkg8oeQDZir879rXdD4iPxfOYXaHvFw9OtAMwxXRSmd0HtnH6tPWvQ
	sVzMowLe4QuOnLT21HHYzFrJ6q9/jDkD57w7fnhGOrB0Em03b9cgYpvZtpaCubIIwtRZAVKZO+o
	qORjmgVi9hD6fSIw7kx62SKkKu9ZZQmcpN9CQS4ddBk778JmTMytdkMQgWphGKe9SNrqsI8CLZ5
	0iIgdjE6+XYbMYbYendOtM8hCPR7WEuEha4f11fBe3ErI44Vtazho/7Ie5Oi2RsuShn1wRM1wiW
	RRsFpafFkDZAgzTgWUnQwor2hY9YnVvfZBFpDBFhMT66YvkxNR8Dshzw5BOq8gnPRXrv9OYJ/0p
	LmXmzHyiPdXWTLQek8Y1
X-Received: by 2002:a05:600c:3491:b0:4a2:c2b:a91b with SMTP id 5b1f17b1804b1-4bb8880014dmr754817035e9.10.1796113365376;
        Tue, 01 Dec 2026 00:22:45 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm917698975e9.9.2026.12.01.00.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:22:44 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Tue, 01 Dec 2026 11:22:29 +0300
Subject: [PATCH 3/5] pkcs7: Clear the ->verified flag before checking trust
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
Message-Id: <20261201-pkcs7-v1-3-ace9edcd1a53@pereq.eu>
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
 Dan Carpenter <dan@pereq.eu>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

The pkcs7_validate_trust() function can be called multiple times.  In
particular we call it with the .blacklist keyring and then again with
the trusted keyring.  The ->verified flag should always be reset to false
at the start so we don't re-use the value from the previous call.

This doesn't affect anything after my previous fixes are applied but it's
obviously the correct thing to do.

Fixes: 56c5812623f9 ("certs: Add EFI_CERT_X509_GUID support for dbx entries")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 crypto/asymmetric_keys/pkcs7_trust.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/crypto/asymmetric_keys/pkcs7_trust.c b/crypto/asymmetric_keys/pkcs7_trust.c
index 7f8b80c8488a..82ff3d2bb4ac 100644
--- a/crypto/asymmetric_keys/pkcs7_trust.c
+++ b/crypto/asymmetric_keys/pkcs7_trust.c
@@ -168,8 +168,10 @@ int pkcs7_validate_trust(struct pkcs7_message *pkcs7,
 	int cached_ret = -ENOKEY;
 	int ret;
 
-	for (p = pkcs7->certs; p; p = p->next)
+	for (p = pkcs7->certs; p; p = p->next) {
 		p->seen = false;
+		p->verified = false;
+	}
 
 	for (sinfo = pkcs7->signed_infos; sinfo; sinfo = sinfo->next) {
 		ret = pkcs7_validate_trust_one(pkcs7, sinfo, trust_keyring);

-- 
2.53.0

