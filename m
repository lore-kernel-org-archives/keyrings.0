Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856415;
	b=2QGEOcZrs2+vnjhbz66KEMHFd3Js6mvjf0o1Kw7LPP1VlaZqj+ahiCIfneClpTkwuZPe
	 5Y2RJdLm/2nZMVT3109Wj9CI+t7K6ECm+ejzJe4fVLZjcVrAfEc4J1P5C7IU6CbfT7fC3
	 CRjidRARg/UgIhcU47I1xxX2d0YCw54ZRziedCX1wPEkXn/B3I9t/sZEkVnQGb3LjtU3U
	 DbaPvlS+BBGgGicGS5r3fDcdxe/e8EGmyw/Scc6SxpeFG/b4wBnj3kMxS4UC9JpBKJbDb
	 J9o1LNLY73fVUOAz8x4SuOEOhjorUcJ+wnZi3KUTSuly8xu01NeSpDWtWkpGs7VXePQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=afofDBhttN5eXif24VGRF04Dtu6SLb4ZczUuOpcXEeI=;
	b=EtE2qEeU0hv9Rj+/NmcCn/tb88oIcDgl1dXWkYAcxGAW/A9UlQwryM/0aV6AgdcbOnZy
	 qIGF5dN737U5vYr8jRFVEBLt6+qclSHfTrRCx2XtnoG5+Hi2BoF04qFkk09Q624wAal/6
	 CU3pe0dnQldPkklN/Dfx1JMx/1ZSZLia6NNkxhRvW7Y88OYwCB7sbn4eWP8UIb2mK5CmE
	 NJCWVAOQWrH7Hx6vlQyYGV+d7ZijgbcKW2nu2Lv+DPLarXQof5LB3BBp/GnM5rgog+78L
	 rB8zG8ZTLQZpT6rw4Be5ymqYOB/ANDkLZptIZ30fKFA9rPrvSJ8iN/viqOZUMI2aQyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=csgz5uDg;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC5F606A327
	for <keyrings@vger.kernel.org>; Wed,  9 Dec 2026 22:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC5F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=csgz5uDg
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so710283a91.0
        for <keyrings@vger.kernel.org>; Wed, 09 Dec 2026 14:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796856414; x=1797461214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=afofDBhttN5eXif24VGRF04Dtu6SLb4ZczUuOpcXEeI=;
        b=csgz5uDgs2laOPQZhMOWpTsRqTQFQZORukQZ9JIDhQcsgNrA3Bh0IDxzWT6nZtCkbv
         Y0GuFPeHXYD3x0lYWV60e9ftFsbYKT3VNDyNfpjLGPBesBguoXvt2Ncsd9lWt0GlOJoQ
         MI3pX2Q9UG23ZeaAm2iS1qpm5zLiWX6RvVB+VJGK5+BJ7yQuiz4b/t/ZkvQvawjmJiSs
         An/DgZtsZnWzxwoIqy7s3p9BzEOKoVaIKLc9oCXbw3r15fxWj2lATNAdVro7AwfGzJnk
         GDn0jFnct1q2HyjCP1cb/V3Iwp1qEw26RchFDkMnmD7qJGvjmqO11zBYKitmnkkcFAU2
         FTKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856414; x=1797461214;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=afofDBhttN5eXif24VGRF04Dtu6SLb4ZczUuOpcXEeI=;
        b=NetlQbtKjCfc7XH/0kLzmj6obC2en9GyeVFRtWATt31CZBAwAx5AZAyWUlmQoenAAx
         Gg1tRuXmPAHeYjn82QtYIICAnmevtxEdNQ6Bxizc74H1b1jUyLWwqgIq2/zNPhu63ol/
         3bhy3nubxJ6p4K34kbGkA3RV91vnquAS8al7tL6Hl3KGlvR/8V7r2gN9IczaSCYf94uA
         yGeTYFh+l+9/FNH54yC8/vsbS0vMkx5kY3As8Wym9ebs80jfrabwIF2wUe/ZmNH+HoQk
         MeBBOn0IZUsxJemws/8PZ8KsvnJz57aBdX4a5AJzwnGAzZ6bW5+g6RKZ+u/GUPJwNfI3
         MLNA==
X-Forwarded-Encrypted: i=1; AL+hErEbka/6rIiHtpUK7izqZjJUn0waWCmhqT3+h2wZEQPFZsxj4SrqM48xHO7aZf+LsWj4BEKbYLSwGA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE4IcOhb6yOYRjy385D2NS8CTSmsUoH3MIFEIVvB+y9B066aaQ1
	pHLL8KAWBorb/dOJl/ecKMbOG91MlvZ0t7+MrTFrpmcUCG02VMOB3xlm6g1WcmH+TwL39LWWeIJ
	jEdWHNybPrHa7ZrlBm1naIggC8opMNknqhaVOZube65ZXJQ/GrhNX
X-Gm-Gg: AZFdTZdJbFaFKAcB0w0eG3OZcclfdxhp874k5+/jbhlRi40+eCiWqv8YsoL7A7pMoHQ
	yILzzzO/do5Hv3vrPT75WEQmGRCqOsteQouDxcE4jbYqyLUJIIbe09L67bLQRJ5+V0HLVV9GpyK
	O5Oxfp6QntgIBRT10dS2CdL2sB/TBdCUPxLZQz0yB1ID7Mk6JPVaKmLKOTJhJF2gMS/fJmjpFmF
	GUfxRPBZ3W6V8ZP/2Clgwhbi8f7WMnFKCWbZRrvQACJhjMODpustm564iak3q2aCxMn6VSlAVB/
	HsyI2NKev+MO633ZVcf+zKtcR4aaJ3LT08t0+xD75P2e5pjsMvbmIXVAT+30q2XT/J7x4dPuo0d
	PX2Zg/jxJmk4KxbxVBCIzJgbepKU=
X-Received: by 2002:a17:90b:1c06:b0:3b8:6d65:d43b with SMTP id 98e67ed59e1d1-3b86f70c2efmr4104201a91.50.1796856414285;
        Wed, 09 Dec 2026 14:46:54 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8a0503291sm198419a91.8.2026.12.09.14.46.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 14:46:54 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>
Cc: Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Mat Martineau <martineau@kernel.org>,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 0/2] KEYS: Refuse two keyring cycles that are never freed
Date: Wed,  9 Dec 2026 14:46:51 -0800
Message-ID: <7ddda417-d788-418b-bdce-b36940c772c8@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Two ways to build a cycle of keyrings that the cycle check lets
through. The collector frees neither, so the keyrings stay
allocated, and charged to their owner's quota, after the owner's
last process has exited. Both take add_key(2) and keyctl(2) and no
privilege. What is lost is the caller's own, up to its key quota, so
I send this as an ordinary fix.

1/2: a link that closes a cycle through an invalidated keyring.
     Since v3.13.
2/2: a cycle made of one link and one restriction. Since v4.12.

Both were reproduced on mainline d14d00a5fea1 and are tested there
together (KASAN, panic_on_warn=1, and again with lockdep). The
reproducers gave the same on 36727e33dc6a, without and with the
series. They are not posted; maintainers can have them on request.

This series was produced with an AI coding assistant and reviewed by
the submitter.

Andrii Tereshchenko (2):
  KEYS: Check for link cycles through invalidated keyrings too
  KEYS: Check for keyring cycles through restrictions

 security/keys/internal.h |  2 +
 security/keys/keyring.c  | 95 ++++++++++++++++++++++++++++++++--------
 2 files changed, 79 insertions(+), 18 deletions(-)


base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
-- 
2.53.0

