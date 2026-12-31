Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702481;
	b=SP518/PzkZq/M04HQV50xVc0PxxJXpBDCqELwi+GPcUo3eJBMSX24PCo/2A3OXkMD+3q
	 SVdE9Eot6DJynkW1aXVqhQMpoKwZ2INdWIs9oBO+nFuWUP308xe4ylmI5rS6XDCYVuL7L
	 PE5dIWmrEc44c7AehYEj+1oiQXReRKmToQggRSpeZDdA1DkcOCcrSpSRB3nsGjpKFdsgO
	 Prgq1U7LwES+ZOqbicXWS+bDoLxo7xIheboFJcyCCdluJvk5XoivIG8aGytR9RkOEaWtd
	 nKQlGqpZwajqXphIr7nhDpe49ZCPXXNWbz00EtGU7UWXB9uuPoU9XheaMsIrowJnFZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tu5nGp0UnwFw9Lo+Ghq8wkrtW/lENLHtjjft4z8yQm0=;
	b=unGA73pR2dfVlbUmGjhwIc+mTOPxsCShx1Nq+RCIgbqYqestGAz9tbGxb4N94X4M5M00
	 rXN87BAaX04HsYhv94Kx/aRH+g+DPQ0941RIfUVLK6xU5Ynoa/K36n9t3cugqC3sKikhn
	 7IyehprCBXwWL1Dazs+pfap85E1r2fF8kU3Prk31xPaXHsuw+NXtBiya3pajTdEKRfl/E
	 wYqHGdGULlAD+343Nn+PslBHmC7ceXJ0QG3CFaj5dyRZP88wBvpaiUtgAZoZKQkio7SW+
	 /0C6dVHZEX9oThAEyE3qjjD9UIRX7fnzTVJsXSSrR5wAMq9uE+B5F31o9a06Wk9fyeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zKlhTa6s;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D51F606A683
	for <keyrings@vger.kernel.org>; Thu, 31 Dec 2026 07:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D51F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zKlhTa6s
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bc1dff4e12so1071001a91.0
        for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 23:34:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798702479; x=1799307279; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tu5nGp0UnwFw9Lo+Ghq8wkrtW/lENLHtjjft4z8yQm0=;
        b=zKlhTa6sb7SKsV5V8xbmz31tDWKuUWrEheRZ9Gubv48MyOpGSYIAQvtr/M7HmNxo7N
         qzTk1UD2SoIJYbCn9++fyCEE3Ji+A2BWYDGnvq7VDcoKR4U/sig0KpQdO9JIaL6R1ExT
         Trl3dxa7FC7K/xpLRdG8stZtCdKH+rBZJ1HHVvzcdvgKTzcnwynuwaBWjFE9p3/hY4xf
         Lk1pf0Ey4a7sy12UBEmqDI5DRqN/ygDRbfrlnHtRc0k70R+NXlrOF+F2DzyZqgmIDrNx
         PgEOInq1Ll1ei5bUy+LtHUyTK6T7j+VXYc56gYm9nnGlONqmj7sFktmtcFb3dFPq6X9E
         GV1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798702479; x=1799307279;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tu5nGp0UnwFw9Lo+Ghq8wkrtW/lENLHtjjft4z8yQm0=;
        b=Z4KFUmYwQs9BPWqqW1RvQssfZDaFJ9n+PxLHc7QtUKAHag2KtJrC6FQipRe+XmbiZc
         90nZ/yPlKJYX2DqBDwvYzxFdKc3jU3aI1F1UzST124pUJmtcDNwQHfMC1pwjVm6x+SgZ
         1F2bOtUSBL5OgMypDgfMv4WAASUfsxrHqnI/XJmprYeKKoziyQM1d1v9yx185USqqAMn
         4IqsDwDBkY3EUc9ybri7Sx/JVLWGKayh4jP5rA6FpI2n/KgX+H6pGGaZZrU2JsicqwgF
         duIFKm5Ei3xZOpL6hKbqZjaNe1rWyfysaGiQSvdwLAf4pQMGdW4c8fGdLaw1W1XSKO1K
         pxWQ==
X-Forwarded-Encrypted: i=1; AL+hErHgCGKaOjtxM8GXE++S0hv03K1RUyKVJjOhqm86BZRQfe3BGDCd5qrer2WuHkAXGgZRNIQEqdSuEA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG70sKHgXqHUtMX3wnrpW4+B7yURFRcAm57rkh6TCbz6sLuAB1L
	2ghsY4ApoWoXpPuBYG7DWbNsUjORQtOOpg+6qgTdyGwEvk2kl2wA/TqL
X-Gm-Gg: AZFdTZeRcgGgUwovU+SHHmGtsgN+3lJBFka1Zc5jwvW7652mshH8qWplHLOc7XD4dEo
	snTqoYgWvKHTl6iZ9UiFen1l88P25Px0lhFvWCSj8iRfCDI/UR3tmvAP66L8WpeE83oUtQT0QaN
	WvssuZrtUCfOyalI2Od8w2cb/jD/CbdhxmhPmfJaAL8qhjs3mTKY/Rlo9bsJjdiOVP+qeJuYD9S
	C55JQfh8CtDcMxagZJx2HU/DQzlpMcnf8ECS76oh+yQCUE4931LyANFrKr6NBVLitjp2ymYkTQj
	zmf6COIXtQGDEP/aVmQyOSfda7y2w6kX2/BSeY2bSrLZwCZ2TgO5ZotBWREMR55E30h/z7xfx9W
	Qnrka6h2VhCPhjUn2M/biyWzJtttRA1UHdfWpxIrljXsGYccr7P3BDcSX+pfA8bB5wIsRcvyNXW
	sBv/KPVr6WrFVMDYM2Q60UYTMk568wXFTlr+gxu4VXOCHKubnDutaku0YbAoqKmoewIwH55NoWf
	6FEqPZ47Eh2llS6vYif2tVcQb0QhvPc2Lzt9dZlTov0zB3FwjXm125OwpYVArnFxKhitri1iqta
	/uEJqC9iDCZXlPTy05q59Y7pU8ZUWRk3NSMwqcXzhJgeF1s=
X-Received: by 2002:a17:902:dac6:b0:2f4:990a:ee19 with SMTP id d9443c01a7336-2f77157da4emr383434805ad.0.1798702479428;
        Wed, 30 Dec 2026 23:34:39 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f792a6050dsm171869415ad.5.2026.12.30.23.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:34:39 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	Lukas Wunner <lukas@wunner.de>,
	Ignat Korchagin <ignat@linux.win>,
	David Howells <dhowells@redhat.com>,
	"David S . Miller" <davem@davemloft.net>
Cc: Stefan Berger <stefanb@linux.ibm.com>,
	linux-crypto@vger.kernel.org,
	keyrings@vger.kernel.org
Subject: [PATCH 0/2] crypto: ecdsa, pkcs7 - Reject empty digests and unsupported sigs
Date: Thu, 31 Dec 2026 15:34:32 +0800
Message-ID: <20261231073434.3134071-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.98.0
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

This 2-patch series fixes empty-digest handling in ECDSA signature
verification and closes three gaps in asymmetric public-key and PKCS#7
X.509 signature validation where an empty digest or an X.509 certificate
marked unsupported_sig can reach the underlying signature verification
algorithm:

1. crypto/ecdsa.c: Reject NULL or zero-length digests in ecdsa_verify()
   before invoking ecc_digits_from_bytes().
2. crypto/asymmetric_keys/{pkcs7_verify,pkcs7_trust,public_key}.c:
   - Prune any X.509 certificate with unsupported_sig in
     pkcs7_verify_sig_chain() before checking self_signed.
   - Skip verifying last->sig against the trust keyring when
     last->unsupported_sig is set in pkcs7_validate_trust_one().
   - Reject invalid or empty digests in public_key_verify_signature()
     while preserving empty-message verification for raw ML-DSA and
     unprefixed RSASSA-PKCS1-v1_5.

Tool assistance and testing:
- Code review and initial patch drafting were assisted by an AI coding
  assistant; the author reviewed all changes and verified them against
  mainline commit f69035c81d74.
- Both patches build cleanly with W=1, pass scripts/checkpatch.pl
  --strict, and were runtime-verified in an x86_64 KVM guest
  (CONFIG_MODULE_SIG_FORCE=y, ECDSA P-384 signing key, CONFIG_KASAN=y)
  for both keyctl(KEYCTL_PKEY_VERIFY) and PKCS#7 module signature
  verification (including valid-signature positive controls).
- Not runtime-tested: empty-message keyctl(KEYCTL_PKEY_VERIFY) paths
  for raw ML-DSA and unprefixed RSASSA-PKCS1-v1_5 (hash=none) were
  verified by code inspection only.

In accordance with Documentation/process/security-bugs.rst, a separate
plain-text report with reproducer details is being sent privately to
the maintainers.

Li Sheng (2):
  crypto: ecdsa - Reject empty digests in ecdsa_verify()
  pkcs7, public_key: Reject empty digests and unsupported X.509 sigs

 crypto/asymmetric_keys/pkcs7_trust.c  | 3 ++-
 crypto/asymmetric_keys/pkcs7_verify.c | 5 +++--
 crypto/asymmetric_keys/public_key.c   | 6 ++++++
 crypto/ecdsa.c                        | 2 +-
 4 files changed, 12 insertions(+), 4 deletions(-)


base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.98.0

