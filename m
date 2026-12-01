Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113364;
	b=Q8/0fmm6G9IopxzBzPxjsd7IEaXSx+xX60c5Ds7t+J4W38lMEnmXOPg68muhGlYWwP3a
	 hNzNUjKCqiOoKtcCEcaHe9QUTXmnxW32a5qX0XLklEsyxsesYZDruLmFnRUR3F5u6iR2J
	 6OkrLo+dTrgVUbjN8iKfeNz+0uMOuaOj4l+RZanytGNx/2KvISpOUNfdSHYy6ozXcYeLw
	 QavDPn1RzSwdVxrM8KvURycOSwMfoDGoIYr0N3hAkAnoS6+OUTwAcqZdA0IvKkLabk3mM
	 7hHWaLiSTpoV0ChPN7ZFKkLsQQOA5KWF866uBzKS9UfC6/77zGrthrR+qgFNypBmobQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7d3X5tW7Y4QFZ8Fl7oH222LRIYyec/L6gtLUCrE5Dsc=;
	b=iF8qvXN+jfm5ZR8aal3nrGCKaCG6PxSFHWS0Z8avaA+Zc+ldG0K2jdEOgc0BuBIDt6X8
	 yI5paZvi4WhPDEoLq/sw+q4pfj9hJp0JLGKSXdGyoGwKFqPtL2qDhfcuWEdB8ZBgvlbup
	 Hei+YJgTQEKqeMogaaTKp8NZqK6yWmt7PjpISyi9REKeSjVJXlG63syuZggz3FAEhm7yV
	 FoOOoUxbeVEs/50Mm4+d4Oci1hIg3US+MHUKo0k++XMr/EWQgsclbBO/uMBH+dIwwHVb/
	 cS0lsxOqXiBpG+0y/qcMZ02nfR3aSkN6hPwprowMsCsnCUM6Nkg4RFFY+WhwSXO3mkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=U7zHZy4M;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD67606A320
	for <keyrings@vger.kernel.org>; Tue,  1 Dec 2026 08:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DD67606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=U7zHZy4M
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb606491faso59353455e9.3
        for <keyrings@vger.kernel.org>; Tue, 01 Dec 2026 00:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796113362; x=1796718162; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7d3X5tW7Y4QFZ8Fl7oH222LRIYyec/L6gtLUCrE5Dsc=;
        b=U7zHZy4MiVl1B9iFn7/vH4tri5aXlK06WIXCO4CR26hZgo8DO9/qGD3hOThJOdaS1c
         P/+INTnp9z6oFK+RqZF/5gcrSgckuw4oCedf1K2upJnSVYTfOursTcGoOYvm2VrI7520
         jtYM/pwfG0FnZWL79AmCZmsgV0qDhiX9Q9oCB34QujVTaPqK01dyBmCnzK3RuSStTTcB
         ZLBWmOTeQyzVsp8FZ3c65rXSrC/SISEtKafewqvYiaUcLzdQItG7JswzDfPKSMnE9wue
         i0h8BcJw6GPik0izgyDQboFW+FODai2wHnXJc7rvz4iBhqYuLynVDcHz7NqvlfcPYo0a
         N5dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113362; x=1796718162;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7d3X5tW7Y4QFZ8Fl7oH222LRIYyec/L6gtLUCrE5Dsc=;
        b=J8WjO2fTmaX0Jl/TUUqiX2qeQthqfm1lqPetyTY3aVlmQzmTTyC4TV8ZSiMvdOND8V
         0QdwbNPsByxJor7nkvXX0eED/IMuRecbrj1hva9ZtHCwfPW1hLwbyyxPBIMVg+8OM+fL
         ht4uyKfzZ6o8PXD6a3aTmrR26hjwMmXfEHzPr8Q+bmsjT0YN6U4Nr0jDwOKITA4Ybmw2
         5M24i3Q6w+4w87G5Ntpj1PmYYUmuLaVDuMEJxiStnLF3EyqUg2ryT/v7lHi+pr4PKyes
         G2CEn2FBS5UQt/pWP9ZaRcj1124rZ1vAo9BJswd3sqsBAcKixNRoHsfsgSEJfB4s7PSZ
         hi6A==
X-Forwarded-Encrypted: i=1; AL+hErHQ3QW8hOc96q4JrjJB3vlW/ro78s7RmaPzCY8F3YEQocO2MLT3UNEhbByZ4JS1b8vJqFy7ti94/w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/3DzOtNNWItXfoFnlZZ88EUEjTYFjXTstXGE02QOSdIsc6VOkD
	Dd61n05HdUEHMmw+mXsZkmwiPuiEdV0H6uN3HgoAw96KIQLALCvDfMPSFO0pX7qy8f4=
X-Gm-Gg: AZFdTZciddVqHuT1X4/rot4J1p8yiVdXnCKP5Atu27RnfJKuCL8zkHPTZCE32Mldr2c
	aw75JGW1yG6Ae6QN9I63rcEkP6bU/2oPos/hvPo7rdtxuQh4bjtp2TN3g1+OUk+LN4duWTZKsm3
	rkWXkjBvDNqxETVB3ULFlITA5GSOy9mC31wdy9GaBktFauaMFkK8I2l+/rbtHAPQccWL+JcqYxq
	QL67EOysfvCx4K6wJq5zqdEp/6IiOa4FKIlem6vRNwZ6Pedidp1F8BlkvxejFoAmqeT7OmpzU6s
	sZNKTn/5Qo/VsdyfJ/D2+qw98zR3ePkPd4t8e1t+74JhRv3yoYqUs85TiLU/4fXcMcWo1KaXbWp
	dbTW78CtsQKYORRokw2dL4ndE7+gS2Uh44YfH7W04UC2+DDjmdBdHV7ol9ccvmAdQH8x7BPqS+y
	hZwkIlXbjCVAtBQXbAzSt3g9EcHVoW43/3wnkTeuFHeyltyP6EJFiGfVBgdAI0IPyFgP0aSGlCf
	TqsKqhcmb4e6bMvxkBYPGfOPXwkIBs5GfMOa5b9f7vnGfP3tdIITq2upwFAykismCtLughIW9JN
	ysVtlQH5bCcPFbWJuUA=
X-Received: by 2002:a05:600d:18:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bbbe79011fmr156606535e9.12.1796113362443;
        Tue, 01 Dec 2026 00:22:42 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906d6a13sm602982385e9.3.2026.12.01.00.22.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:22:42 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Tue, 01 Dec 2026 11:22:28 +0300
Subject: [PATCH 2/5] certs: Fix error checking in
 is_key_on_revocation_list()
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
Message-Id: <20261201-pkcs7-v1-2-ace9edcd1a53@pereq.eu>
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

The is_key_on_revocation_list() function is a bit unusual because it
always returns errors.  An -EKEYREJECTED error is bad, while -ENOKEY
means the key was not on the revocation list and that's the success
path.

It works by re-using the pkcs7_validate_trust() function to find the key
in the revoked list.  If the key is found that's bad.  If it's not that's
good.  The problem is that pkcs7_validate_trust() gives up early with
-EKEYREJECTED when it encounters an invalid signature.

We could write a different function that doesn't give up instead of
re-using pkcs7_validate_trust(), but in practice a key with a bad
signature should never succeed so just treat that as revoked and return
-EKEYREJECTED.  Or if we hit an -ENOMEM in a non-malicious situation
then we are already scuppered so rejecting the key is fine.

Fixes: 56c5812623f9 ("certs: Add EFI_CERT_X509_GUID support for dbx entries")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 certs/blacklist.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/certs/blacklist.c b/certs/blacklist.c
index fa561c12eabf..abadeeb5baa7 100644
--- a/certs/blacklist.c
+++ b/certs/blacklist.c
@@ -294,6 +294,8 @@ int is_key_on_revocation_list(struct pkcs7_message *pkcs7)
 
 	if (ret == 0)
 		return -EKEYREJECTED;
+	if (ret != -ENOKEY && ret != -ENOPKG)
+		return ret;
 
 	return -ENOKEY;
 }

-- 
2.53.0

