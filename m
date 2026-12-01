Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113358;
	b=jSSrJDqa4oi6hiwDbiWfcw0roFV7YgFrIW4rL9ZgZMo43aJnOnU1knj9zfNXrUWfhqwg
	 +3ebHfa9leRTPrqEWGgp+kuDcFKlXqFMyWnAjH+cYj0lJxCjFbYcDmSKet4V78RHlqLVU
	 bhOBSsDUI4Dssa0jbdm4IcA6SydyDtc4Jp/Igq3BW4+Hhx1EKA/cLksLU5pIyBjC8f+Aw
	 pdq6hsu3tu49o9if2I6+VjZvKRMBunxdm23oTFB+tI/cLUH1E6/ufuxsNAT8w/aek97kc
	 ZWFrzFsq+ksJEdueCt8qGpaqE04IEnCveU28gFXwd7Lc8eDDFQgFff71EE6T01Sk9Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=jOcM/bkhfbS9oR04wKAFxnYb7AxoE+AFXbX+F06v+e0=;
	b=0oyDwnBuJl6nyjU9hAypSOxlrfc0VlRiz+l70mBGFEBXB46YdBwiWsNS8eYsyObGGuxh
	 2temMbrtzxck6yc1qlIpLD6G5qSNw+t0FeHS7XRwLXqXcYYZ1qsGpStSYAZsaRlxaAxBg
	 GudtOyTmLa5bIk/ee8Zx27fTCNq4rSmVHKeIpDbhmjvTPdS1mCKrOkxmznkYtUrBAUMEn
	 xTG7wwOwpAW5GOXxmxMwrJPf2iQp8E5TLSscGxRgDmgMAIHmyv+KOgvGuLBQPkwGifVJr
	 KVoVy+ylCKMylP/VE8OARjIx/FqZ/SgjPioi3wl+YjONEK2GQ1KZMm1E6JA3sI7RjlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=RjWHXKUG;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74174606A325
	for <keyrings@vger.kernel.org>; Tue,  1 Dec 2026 08:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74174606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=RjWHXKUG
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso88175865e9.0
        for <keyrings@vger.kernel.org>; Tue, 01 Dec 2026 00:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796113357; x=1796718157; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jOcM/bkhfbS9oR04wKAFxnYb7AxoE+AFXbX+F06v+e0=;
        b=RjWHXKUGeJ5FvAyrBu9W62iBYg5WFsO5zMFpRapBY0hSGnv9bzosdsJ1JJYG+R/6ZK
         VikWpxLnVIzajv3+WO7IzwkGYixHWpjtluO9WACH/9/BCJjIsjSCKeCSM5J9Hvavqzur
         fRTAcE7CuVgn8NL7HTbLgUTipDqTpBbLx5HyDTOAN3jL8WlQ7F0OLvI9bFJ224N7oyJb
         YfPfENupO0o+IgEZ+APjwagRBzC1tf0HCkG7NxgIWY9iNjlsMczVKt9l8h0mZGc00UPu
         41RV97aUvpQiBMz/Vd28juaxiTjrucDwFJBeBYoFWJ43G4IjBNYZ9JkmnlU4Bl+woyZW
         oR5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113357; x=1796718157;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jOcM/bkhfbS9oR04wKAFxnYb7AxoE+AFXbX+F06v+e0=;
        b=ogQx0n5Vwis3yGtWY+lnIIcmaoaDu1bvm0SmdfI/mCi39Y4piqJ5HmPlPB2h4MnYvC
         7TCit9xeGAiaIGbkTssIAfh3De/ZPG5gfW5RCroS+AZKwLScQSZsj108qlhF0Ng+qnIJ
         YdHGQKGsz8RaGNaKtwszuViLPm5zPS8F5qZYBo4iLfrltQUUC47CpoQ3CcjQXpHLsz0q
         R2A0ocLAGs1+PScpeZgFuoVtD3e+IOfIxHrQOT9zt4DqM9NiupasxPn3+6KbAJYTQfR0
         8HzEgcfk4KeYnlP6DYkrX03vbryjD/xJa/2lSyga4wVEa/8uH8DV8eG8c7iH1VcGy77Q
         H83A==
X-Forwarded-Encrypted: i=1; AL+hErGn8K9S9oGQK3Mi7/GSb0LYPIBEb6uXs0cWDk6hBmhuD2I7laAqVZ4FATnMr7HJx55DBqUosOuRvg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9bOPkfuIT1beFPriP/uVvABeYZLGa9EnVlGQj4RLmSKOublUFt
	TbAzaLEWfzAj3CV6ZlR++5jFBmrBk5A4/47Qz+oIIZw5mJWXEJUz5XnPxtsUA7Rwf2w=
X-Gm-Gg: AZFdTZfpFo9E6qk1A4mc5S/B0QxiMPjBBvxx85yyDgQl3ga50Sl3qJDBNIIzQ34yU1k
	KKlW3viaj1SJ5n1KQVfn/H8Wx7BaVgxctPynOHpTrRJdD3dWLX8G5GyY42TsjbcjYednuJs5yTc
	esl6llfHfREFrm6OTU49z3dqUtIjZMRiws4rnfFM5kyQ23vj1i0f79HMDRic/+r/zb2MgUl2ylx
	uoWtujgaBoZ+9LkcWEL0Y2kOzsQvkfQU7xRl000ta8ohLCLbKkDyzvhOG5e5SxImKntggLwFw6Y
	H0TIA3ziouSKjxAYmlH3Cn9Nu+pnQi6WxIR2T1TPh1TOr3nLuasXNTYUB05ounaSpGqSNOx30O0
	EnjCKyFF/mh82pwqCbv8QEA66K3hlC3FsnBVWups66eE85ilY292hCvyDdaA/FPlhZgeA8U1CvJ
	Cp/jZ4d6z2rDsqxEKzWLyzzpo7c5pxKiGjVk/+d2hI4l0LSt+TUbDnmf17cV9D4FDePsPpmAXPC
	X8gmv/fBtN0t2CLTzd9yDcHAoMEimI6YUqy0yCTs7dwTmTCuKz+PfcQycRuaIB2gFi+4yLq/dFT
	DZZZlIsWkwQFNZReaNx3ZUMSWGcK/Jt57kTb5CBVGA==
X-Received: by 2002:a05:600c:4e0c:b0:4bb:875b:f23f with SMTP id 5b1f17b1804b1-4bb88827f0bmr689806765e9.33.1796113356580;
        Tue, 01 Dec 2026 00:22:36 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm1039322965e9.3.2026.12.01.00.22.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:22:36 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH 0/5] pkcs7: Fix some certificate handling bugs
Date: Tue, 01 Dec 2026 11:22:26 +0300
Message-Id: <20261201-pkcs7-v1-0-ace9edcd1a53@pereq.eu>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqDMBBFryKzbiAZqJFeRVwkcdRpIZVMFSF49
 ya6fI//XwahxCTwajIk2ln4GwuYRwNhcXEmxWNhQI2tQW3U+gliFaLvnrbVk0UNZbsmmvi4Ov1
 ws2z+TeFXz3XhnZDyycWwVHVnqoTz/APrxUL2hgAAAA==
X-Change-ID: 20261201-pkcs7-22b85760f720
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

These bugs were found through our formal analysis work at Pereq.
I tested these my loading signed modules.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (5):
      pkcs7: Don't trust a blacklisted certificate
      certs: Fix error checking in is_key_on_revocation_list()
      pkcs7: Clear the ->verified flag before checking trust
      pkcs7: Reset the signer identifier fields and check them
      pkcs7: Fix support for subjectKeyIdentifier signers

 certs/blacklist.c                     |  2 ++
 crypto/asymmetric_keys/pkcs7_parser.c | 14 ++++++++++++++
 crypto/asymmetric_keys/pkcs7_trust.c  |  9 ++++++++-
 crypto/asymmetric_keys/pkcs7_verify.c |  3 ++-
 4 files changed, 26 insertions(+), 2 deletions(-)
---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261201-pkcs7-22b85760f720

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

