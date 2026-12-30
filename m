Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636751;
	b=oaAQl2qSACjAuuWCv/KiUt9e4RyZmzekzS2jsvfwnXc/uLVasdiW/7Cae6zm5xRgBRMO
	 tNkD9U8yCwjCr4raHP2SnOAkRpogHz9m9GHcXwFq1MHeyAuMeySI+a009isp4LtSYbs7/
	 nryFp0OXc8xpGivzU/pSCtNENN3F28ECdovVUkcywD83zbxAoHJmMNVDXOogvIqC7Op2l
	 9RuioLeoeTdeT+gQ3msoM4ukpq1tigyqhPP9AlAqSgkW15xODLdBdHtwuRUv2YUoQmNjp
	 /BE3YGwOnb1DJLucziIHo7zbVO7VBZsXEsqezKbl+UEo0d7QsGqCO/YFLPG1dP+HeCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XqKzwAWTphmOiA+6xx0IR2qfHsMf1vzOPb/orGVhc1s=;
	b=ZHu3NVe9v6XbSUElOXH0hZtGvf9hh5rdlvmHexsNQXpkYROw1gC89efnkE5Y06fac6Om
	 0jZMMeKgBMkrUEWtBFiYatyo++AbSSf5888DBVyLG3G1SX3E4VED1adRTNq9uv0cc1dge
	 BCDAxG2h/fQd7qsTTCYuRQAz5mtCdyXlvp4LCQSuZWsgI+HcisrE/CogKWfm2enLF0GKZ
	 jR/YVtZDddMESZy/UrznhlxGLEL3yf0ZyjOovak2ddN2UB1uPTnQ0plsro9nKdgOU878P
	 2/zebyvIWnWDqamf+OoRcdbzTEEP4QUfdL/0ypk55Bvjv1DOmGfIJUcqgiTEr6btZig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDOg+LBx;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE312606A335
	for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 13:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE312606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDOg+LBx
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f715e64388so43266725ad.0
        for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 05:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636750; x=1799241550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XqKzwAWTphmOiA+6xx0IR2qfHsMf1vzOPb/orGVhc1s=;
        b=qDOg+LBxL6y7jQ/9gyYvrcfFtNtagymit6LZYKu1Dd4lsjz8xSXolLxajGGUp/nE6q
         uLm+GtdeHkJVWqHpSuUp/Qj0VrepUL2m9279Db+JVw2CtRTCSsx2vJ5xsLFMdOOhGUfU
         X2GdzUDU8cY3S1T/VrimTGprBccZUHgKNDYjUz9DuiMl5IoMM/+ptzUnyhqqisHCuf6k
         /pS7xFyHDZn1VGm0RV7PwP/SkyctBZjfnUiLS3llxKAQtjSUeSkO5g9o2fUsFL1BTLBI
         DrR4g6ww1iSnR9fuQHoG7utmXdQ4lNKCEBXHppiAR+GbNkqC7R/H2Q8oSu4N3eFIKD8m
         0Z8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636750; x=1799241550;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XqKzwAWTphmOiA+6xx0IR2qfHsMf1vzOPb/orGVhc1s=;
        b=k2ODWnucotIUfk5sudaZ6nFnhMYYN6VvgcyMz8ff6m1HtlmSUlktTsNE/kDf1RjDhi
         URUQwjUeht1ZWBZnGvxsoMwbSAVA8A8SYaV4grr99LnAoqtTuEHFUcxZyOyq4rLwSpDb
         2Zq1KTXEGgr/NNahf6oGuZ7Iq2JKiF05GaBkP549kK+qG68EhXkENemIZvpt9w7Txge0
         uIrnR/FEgODKgKWJRNenv+Iu6HyUHuS0zDtE1VagxoqJF0q+lUKA8HRXpYRRYAqGUnfg
         dHkANu8Kyv9u+asPuqZbdm/DFv4QEWAWcn4e4JEzIs6Z6v6tk6TEImVE9TIjEjhdFFvo
         jACA==
X-Forwarded-Encrypted: i=1; AL+hErFQOmev9H8M9HpKuvp00006L2Y3eoE2If6ltK5IhyYpMXjwNNXFZqxlFN/oHo8H2uc0OuMauZ4qBg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEIthY8zHRXqbrayGPXmP7+nTsnmxRNOPOuZ1wVqyi0XZG0x/dd
	bY1HfQwavCs2XFgy82glokDnk78BY/r1p06Os0tFOf+U6qre4DCQExLq
X-Gm-Gg: AZFdTZd6FQT2VOIy81Jq3Wy6aueLP4PulQ7Y1vBPyNpE1Tg2wCo0IVpTuQGygFj+8E5
	053qSdsnng5dgmwbFWORVpaHIAFtpB/inQ5tN2Mzyz1n07L6OUMCnQLIi30+ntknlMmbX9Mohn6
	Egxs/g+3H5UIdieCFY1npRnuaBfdQ7LGScU44Ap8UMv+8ejWkW2M8yzOrVOBVCJ2O6Tst+7fUfS
	YHklnp5EfnjyquLRiEYUNReddeogMvzndKjVqHDyAaBiEI/m63O/IBABSo+1LeiHpQadP1pakOs
	NR3lnF2RkY6GeRQrEO14wJjg4FXqXDADrHwyH3eF9OUI5hAFM7k4K9UHHeu/f0IvAz6mgnml/ST
	MMsONHVIcPTWSCMBtIGi8YroWtUOM0sfgCEdSCAbhTS9onIO20Wb9H4BkMMZzYitiHBG/r4lGV/
	iC892gbTh690TP8c2Lf/qCvstGetc26KglI6pS62O6UgV3tbVGCcy6icwvhc3eRmCdX1fHBb26q
	YkDXoLPpe57ZvjoqWbNd5O6eQx7qIGk7aFNPhYdH7AiEq72WMBl7MDSgJWVICbq4zXFPl6MznqD
	h0GODWtm2smplYu41ct9L5YTUU2MFORmkeHl+MqhRpkXjBqoionC4cbrR783kmnrXZhPRwxi8n4
	NynIou7Gb7/SCb+SoSYUTxJPzBBcYjRMspkPBwoefM84ekv+gId17Dl5hlVk65nZg4q/40+43Am
	MXZ3ST0gvQo6ORlMc0j/J7o/ji
X-Received: by 2002:a17:902:fc85:b0:2f7:62fa:c4ac with SMTP id d9443c01a7336-2f7722eb4ddmr247131585ad.41.1798636750022;
        Wed, 30 Dec 2026 05:19:10 -0800 (PST)
Received: from localhost.itotolink.net ([42.117.110.163])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm221730825ad.72.2026.12.30.05.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:19:09 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: dhowells@redhat.com,
	jarkko@kernel.org
Cc: paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 0/2] KEYS: limit the work done by nested keyring searches
Date: Wed, 30 Dec 2026 20:17:41 +0700
Message-ID: <20261230131743.1916-1-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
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

A search through nested keyrings has no limit on the total work, so an
unprivileged user can keep a CPU busy in the kernel for tens of seconds
with a single system call. Patch 1 adds a limit to the search. Patch 2
applies it to /proc/keys, which searches once per key with
key_serial_lock held.

Tested in a VM on top of ec4bfec84a86, also with PROVE_LOCKING and
PROVE_RCU. Finding a key six keyrings deep and in the last of 150 sibling
keyrings, searching for a missing key, refusing a cycle and listing nested
keys in /proc/keys work as before.

An AI assistant was used to find the problem and to write the patches, the
descriptions and the tests. A reproducer is available to the maintainers
on request.

v1 -> v2:
 - Rewrote the commit message.
 - Also count revoked keyrings, keyrings without search permission and
   the keys checked by an iterative search.
 - Share the limit between all keyrings searched by one call.
 - Do not hide -ELOOP behind -EAGAIN from another keyring.
 - New patch 2 for /proc/keys.

v1: https://lore.kernel.org/20261229164916.46379-1-ihopenre@gmail.com

Lee Seong Hyeon (2):
  KEYS: limit the number of links a nested keyring search looks at
  KEYS: limit the total search work while listing /proc/keys

 security/keys/internal.h     |  2 ++
 security/keys/keyring.c      | 15 +++++++++++++++
 security/keys/proc.c         |  9 ++++++++-
 security/keys/process_keys.c |  6 ++++++
 4 files changed, 31 insertions(+), 1 deletion(-)


base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

