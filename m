Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660077;
	b=xQQ58M3oBsspQdaefyDObmUhimPjf40N0Cf7KUTvK77gDIYZR2g9EeYLppydW/khBDgi
	 nkSDKsNwnIaqqyGdjnnepsbI1cyavfdlrgv34zx5lcalGJ61s37Avg0/qh6BCvizyJN6U
	 tu/UrwTZWPOo9aDl1bfla924phIIA72QflPooSNMKBbr9VBZARVtRHvfLgdGhdTii6ZYR
	 sCQUhNCGaT6H/w5XESNEcUDVoBVqZqh33+ysq22was4wiB494wYup1n3eJZp3EaIoTqRX
	 jhWyxvNVZ3Jzs6K/IEbvaGYwDgiFBMmIfZXCvL/mGN599VNrVwScfRQW7m7fyLuQ1Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bSkzA6j9TW3+o/XBeHfg2Z7ohPoQAvkYlyFd5G7j8nQ=;
	b=PmBr3CCyg/120seYVsJ4mskUxyLoKEUOdRdUH9GA9KiPxRNrQRbakVUrZxL+RO9L1fqN
	 SgsfhrBqDWT6M3gYOu7EGSnEO6DLoRnn18b6kkg+Xp9Hbh5Fgs7mguz8X3/Iyvdx+T1xU
	 ssAvvd5PE9LQUYZWErg2r+KOhyqPAgKtgqxLXEnFSvt/ATTGS+ldXoXk+BK8uQLp8lVSG
	 zHBxWt+KWAGaSWI4w5ArY2Es7P/K8vjUeKUfWkBgUX76VjOFp7LjUijTus5RF71zYbFPZ
	 UBfsmUkiiDAkaCDVJ5ynWes1W9eQqA9Dct5f0bGaGuYSuG5O62iM2sTmzgjuvypychg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xd0p1ILz;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4714606A31F
	for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 19:47:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4714606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xd0p1ILz
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f157907a7dso2713732f8f.2
        for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 11:47:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660075; x=1799264875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bSkzA6j9TW3+o/XBeHfg2Z7ohPoQAvkYlyFd5G7j8nQ=;
        b=xd0p1ILzQniqsfmjJmQI2Wb2SRzayIXedzrUkPajsUHjqIdZDpqoM/vfYOM9As8zcW
         r8qcQvSB1I7NjBF1wM9Hr9z00scLF7hFgAaLJsJqOe/c+8JgonuGtIUK+Buxr4aYqaY8
         UMrk4OCQus9x6pRuFCRx0HgAuAOtngKmXTMua4YSU5plns2Ei1r6dkcWBCH/om+DhhiJ
         cjYKzUWR9rCsXYGUay2wonEEkQlW2eXVhhLb8gEyO4GSAR4ssPEnputx+wA277SBIWvc
         WCwVV9/DOi+GrwsH28pYdZz++7dQS50wzzuOeHfmUoKOQl5XhnPEsIlUlKMBtC+CG1gV
         xFBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660075; x=1799264875;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bSkzA6j9TW3+o/XBeHfg2Z7ohPoQAvkYlyFd5G7j8nQ=;
        b=bDZ1bJzyrVuGJmNFJIDYlwSvs62JAGPIEtKJEnVI/WhDptfeHDVbZM+LEMgq2spv+a
         lE4XeJv58Zc6vUqnI2vjD2txX5VgImdfdpSRtkY7tvcCOLpoJFGxOOndNRQ1qTcD1T6W
         ANVlS89tTDMDanw3yuOP5vqH5ZuMO7NHLp05VpenPkEbrPioc9GhWyTpsmvpNdNGR2xP
         0ZpXOs3IDjKrKeKXH/63pElaQsWPmV54rf52zmOfredhCauW+TxPOjFZ1uJLhNYwhEDI
         hsmxSYxJoWLXPH7HF7CxIo/nuMFcIbQ8cyU1XN8xVPGw2O4/9r/VVYb2OjiiPc5xvULI
         Zwtg==
X-Forwarded-Encrypted: i=1; AL+hErGnJIToILvxxtIn3g/FxPwrEI9VrMg8bvgP/OXEt1DNnocvoeA5ccWgjC9/6WIFQoqu1vbIZFjVaQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHXF3a6+EdEpAobMqe5KH7IdC9I9BVNjwv5cAkwEkg5Aklqxno1
	12xugWDCAu7/KF9oz+XGZVPTGaKUh37HdHn+1bWMtXDQzD4e4LpQlqFl
X-Gm-Gg: AZFdTZes6Mj1nRPMTUaaY4141ncAy8W5k1W7UsByKsOe5EpFNwDrqtZOsPC45BlZFI6
	yGF2yW/oyji4TcOqRpK38sriHM21K6+SekavTZaMosmSTX75PdJA43GO0YYI8C+6jBO4aLwBPar
	PaYKNe8H4pTsIeH5cy/Sijl8xM8eeplRPQRdUBRezj0htt0QHM2jF+tweEyVTuS2px2fr4VjgVi
	zL2XwP9U+0vWCtPS++a2X5fY1hSzr8qFsxRvNLeSVc82+9CXvMepUPEAm7kRpkuEcbHTxfFjHLu
	dv7FzTLybRE+U5uIO6ymyJQVZPx9RCVJwqP2NcYoc+yhnVOzUQ+mmyQu0fsR6LIX/TwX1Fk7sUr
	jREdBu77weSXbMKGkq8QNetV/9ZgYQ950/6eaFU8TTwZGsSYOORY6ES0yG8rHdCsbEbe1QxYcTV
	ahjHeQ8WGNRmx0c0KuQPZrYpoKXNDKJGRJZwVkdNKUGKfaXeSyUW1MSCLh+JU5lc9MUj4R31zMa
	UNWkT9M0HFHwTmKOhlbL1/TuTNTk9GVuOFl9yAK6d+s/yGkmEOCCmgsE/owTsY9uo29Kb3SBE2+
	yMG/rhp4Lz85QPoGCkcRNmvixyf686HdSsM1x8IOk0CPeJJoAjbI/BXuI2ICITLNSCvmKxUIdF8
	6OyqIbTqilbT2vWh7FFvcm8GdmYquV7KAuM+ZeBdqxcOcEDUTqZ8asV+7w7oHLbuE8g==
X-Received: by 2002:a5d:5345:0:b0:4ef:8e1d:4cda with SMTP id ffacd0b85a97d-4f00e1e65efmr29643139f8f.51.1798660075027;
        Wed, 30 Dec 2026 11:47:55 -0800 (PST)
Received: from nixos ([2a0d:e487:6ef:7157:76c6:b8a2:cffe:8619])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm59248468f8f.26.2026.12.30.11.47.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:47:54 -0800 (PST)
From: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
To: netdev@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	keyrings@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: linux-kernel@vger.kernel.org,
	Wang Lei <wang840925@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Steve French <stfrench@microsoft.com>,
	Thorsten Blum <blum@kernel.org>,
	BINAND Nicolas <nibi8z@proton.me>,
	Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
Subject: [PATCH v3 0/2] keys: reject userspace-created dns_resolver and id_resolver keys
Date: Wed, 30 Dec 2026 20:47:41 +0100
Message-ID: <20261230194743.427843-1-titouan.ameline@gmail.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <20261229001646.338502-1-titouan.ameline@gmail.com>
References: <20261229001646.338502-1-titouan.ameline@gmail.com>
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

These two key types run /sbin/request-key for a description chosen by the caller that have no ->vet_description() to restrict who may create the key.

For dns_resolver this lets an unprivileged task in an empty network namespace have a name resolved in init_net and read it back with keyctl().
There was the same fix pattern in 3da1fdf4efbc.

changes in v3:
- shortened commit messages
- publish cache credentials before registering the key type so the new vet_description cant observe a NULL cache during module load

Titouan Ameline de Cadeville (2):
  keys, dns: reject dns_resolver keys not requested by the kernel
  NFSv4: reject id_resolver keys not requested by the idmapper

 fs/nfs/nfs4idmap.c         | 18 ++++++++++++++----
 net/dns_resolver/dns_key.c | 18 ++++++++++++++----
 2 files changed, 28 insertions(+), 8 deletions(-)

-- 
2.51.2

