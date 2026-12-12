Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071050;
	b=fUbHY1Xem5o0W7IbWxJFM4X8bpjmxK7Q0fy4EJnAx//UUCJ3OzwPMbATi4UevfFBDdb5
	 rkvvAzzJVVkk+g9Y8WM5fKE4VlMO/H7oWHD3fZrfnBGJkJUcbfW+gkcplMVlvUp40O4XK
	 iPzQmS50MVYWoGiabZwpidROwdhaOp+OvXxsWKIzHYemb8vtOTpupjBD3ElzVir5m997a
	 tn7/bvM/pgtMfhhZtnemweuKx4VkA5mguEl7msWXa+ztOFxfkMZVWWqcIFbYeJR1vbyNG
	 pPVQmAUOLMb3c6jFCFlRPY+Zj2vxlFqYG9pCUK60OnLfTMKW+//nxSwX8GRGGHgVZOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=Uw2unNQbBT+SZShLya8eIH4BLS8eg2LHzag08DVCBvU=;
	b=oWw9MgPa0c2Xa5PT2mak2z58lh/iQA0NRhTm7sra/F8T4a5qlvecNHiModOOhiS61rnW
	 VRWrFq5103KJ53bLBDcHg8ArQtew3e3ttK/aTLpYLOpPPp6zYstAYsfPyEpfFXW1JR6rx
	 BuEFTNTuykJQFN0/ILIHw+C6v1uGibOB4k83IdNqT9hdiKG8A7zFxNU3MuygjpwmNRZaz
	 C/vJPT8ObPLlgx//lCGJEeZ9fepPX/B9WDKmutO3jZLMccCC8emFuiWzt7LuL/pmUw2Br
	 d3JKpQx9oI69nN4W0ALNtBGRQ8yeSCOWPlxcgo4UyjHVl/JXyNwA8Mk6BvIIBV6iNuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="PoS/RsBF";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7CD7606A325
	for <keyrings@vger.kernel.org>; Sat, 12 Dec 2026 10:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7CD7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=PoS/RsBF
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so19807995e9.1
        for <keyrings@vger.kernel.org>; Sat, 12 Dec 2026 02:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797071048; x=1797675848; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Uw2unNQbBT+SZShLya8eIH4BLS8eg2LHzag08DVCBvU=;
        b=PoS/RsBFaeuB76vgZovdX+31wFTxwyq6eBIrtCz6L1SlAGTQYSzEPiYT9KrLnOzy2k
         yuFJ+d+n+JBoT+1YJFYUnUEqLTIBGzkFOC6m/omA28/vz4uozjljz6hr+VwkrZJj3rsY
         ZxfIRX/MLl6yhnGixJAoJm5Ja/exE9WPIFmtgeFNz5Zlh5c04NikQRg/SIvf0YI3zcDs
         Nudk7EmkZLsnF2oGnvj1rVT97HUuyo9vtPIfW2vQYN4aZXkAH4m/wAsLd8aypNHiAvXh
         Q1C98d2qUIg1DDzxF0iW46wSUsBaCCOac4YpzPYYcieKMh7vrPY3vydaceteye8ocR1V
         SnPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071048; x=1797675848;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Uw2unNQbBT+SZShLya8eIH4BLS8eg2LHzag08DVCBvU=;
        b=idmspI0iY5SWRJ7CaQtTelDwPavmwm1zUcQxdjEJjHH4KWYpOZjWeQcUT0z2fIM5EH
         Hn8J+Pjw2gOo2uwXLZyvLoxhXXx9CWEPvnEdroYE41t11z8O/vDNecKlurFrEYA8Clq5
         LPRA8Owgqd64MisUnTHY6oLlvh6vzX1Qr6/W/gMUGzqs3qlfOp3NbWoSpGmyFTDrbexg
         dwzp8rpx8CEE1OWRO9K/sTPxmsO4aLo8qLb9qzMu3NyhMbE5jJFP/x/jVKWOmpHUrzO4
         cIpgaTzLgz/mirzNCOGBrSFEZa1mg7whcgAnQMlK5a5IOIHvep0e+JSpYrB0u4X5fmv/
         H1EQ==
X-Forwarded-Encrypted: i=1; AL+hErHGWp8nQ+UJIhIi/E8PiIthhpzIZgQ+4P6OPrYfstW9kum/yvbjGp5rJpsCzEjG1edpCq3k7nex8Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z/f06VSHVELvEVv5sqLnT2xPK1C5JitwkI+9RRPXRgpLnY+kYBk
	8PGn/fRdZLPxBHpR+wJg4eW0bxo0n1kWZZW6+F84TSimlMWODlzatwnZnp2rz7dAbkaijvcaaMw
	3dosGhYtCZ8GI
X-Gm-Gg: AZFdTZcjl3bROHHwkZEKEVg/ZwETQAMQ7sKhzCYGHVMcIB234R7HfeWR6FX75PfCJOU
	zLysXNTy0f9Kn2dKkMyg5o1ctRM0SgwKw9kk+s2QTxjzYDexLKvvf7WpoyHkyoiAV7VWS2rFnaU
	odUDeFqIA+5phAmIjbYH19I+OyHwm3yaVaueejnI8XFY/8pwWGuBcnLB8/K9rZ2/7N+fJut4/7U
	JVeacMeqvGpINSYU3/ap6NQk2otNNN12fIhCWf7E4GFnWwLoWups+Aax69CepFyuh5k03qnesUv
	FBh8HOLRTWPW/CDlNAkYsrjMqD3pMG36sXVKmtNxZShea8emnMf7q727Qt69YvooEtX4fEwlx+T
	bwk91DP2biKaf7uBtj1MuO94wRNFDjTSxfJC4orx4GIGyZjmunHc0ICivI2Edmg7GksHAigfFGk
	wWJzRt5BBMB987p6fAO4cn0FtkSat4+00dKLyJTxQg/TgKNlAEEhzqf54NYLNV22XRunf4QZ/YO
	LZd43URNbaVKlCCIR7rtWEtnHgUjhAUfxy4OtIyXSXDQxYMJVzI9u7Kvh3XTkE/sbpZGL0AAMlO
	4L/CYdRkqRNizGHstimP
X-Received: by 2002:a05:600c:b8d:b0:4bc:30d2:eaba with SMTP id 5b1f17b1804b1-4bc36818386mr13326415e9.3.1797071047394;
        Sat, 12 Dec 2026 02:24:07 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79e417sm91855145e9.11.2026.12.12.02.24.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:24:06 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH v2 0/4] crypto: miscellaneous small fixes
Date: Sat, 12 Dec 2026 13:24:00 +0300
Message-Id: <20261212-crypto_trivial_v2-v2-0-5102e0810380@pereq.eu>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22MQQrCMBBFr1JmbcAMtKBXESmTdGpHJC2TNCild
 2+iW5fv8/7bILIKR7g2GyhniTKHAnhqwE8UHmxkKAx4xs6iReP1s6S5TypZ6NVnNO5imfxA7dg
 xlN+iPMr727zdfxxX92SfaqgajiIbpxT8VKc/ySLAvh/dhsLgngAAAA==
X-Change-ID: 20261212-crypto_trivial_v2-b91eacda5f6e
To: Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 David Howells <dhowells@redhat.com>, Vivek Goyal <vgoyal@redhat.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-crypto@vger.kernel.org, keyrings@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

These are some small bugs found by an audit at Pereq.  These bugs are
minor but obviously not intentional and the fixes are easy one liners.

I have tested these with live reproducers except the patch 3 where
just I changed "smaller > bigger" to "bigger > smaller" in the
warning output.

Changes in v2:
[PATCH 4/4] crypto: asymmetric_keys - Print the correct offset in a debug message
  Sashiko pointed out that we were still printing the wrong offset
  number and the other existing code in the file was too.  Both are
  fixed now.

Link to v1:
https://lore.kernel.org/r/20261204-crypto_trivial-v1-0-9e0865f6d9ff@pereq.eu

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (4):
      crypto: rsassa-pkcs1 - Fix check for no hash prefix
      crypto: ccm - Fix off-by-one in set_msg_len()
      crypto: asymmetric_keys - Fix warning in pefile_strip_sig_wrapper()
      crypto: asymmetric_keys - Print the correct offsets in PKCS#7 messages

 crypto/asymmetric_keys/pkcs7_parser.c  | 4 ++--
 crypto/asymmetric_keys/verify_pefile.c | 2 +-
 crypto/ccm.c                           | 2 +-
 crypto/rsassa-pkcs1.c                  | 2 +-
 4 files changed, 5 insertions(+), 5 deletions(-)
---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261212-crypto_trivial_v2-b91eacda5f6e

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

