Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648279;
	b=cKrzoPeYiK8nuVpGrIeQJIQWgG/IfiDwWcw/q4mlyxV7o4kEOUfXrscemMPfKgbB4+z5
	 fNa11AMgkAZlyHkTn69IzJ1y47Lo2D+0V0M/z/qtqwNkEadlDstf4vUl/MKI4px9k0jdK
	 /PjU/rd5uaW4t1LnTR6QS4fRxUehRRxeIwpW/fK05VsKPSBNDCN/OaTHoBAcnnQQpwZ5c
	 78MtMqdqlQKwM9sFPpuVIltGvcTUDAyt9QikxhH4bV6Amq8L7VccbZkCl7xq4uJtkZMcy
	 6Hoe2Rvq0pIccqZR2Axl+QrDLTToic03BhDshvmdT/EigCF1mNdm3elgAwfjSo5z6bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xxIgpiJxb7pvXlkCfX7JeS1W/+IKjJOD7S7QLs+rWaM=;
	b=rNbDpX9dMD59YU8xd9DYjL56OPuOGjOaOrvhtL5JfiFmyh0rTA52hm0eoQvd1Dxfbvkk
	 wL1/xXX4aLj87xb2Kdm0mQkr7EN2OfppI6LcEGf+hi9GNWEKTdsVcwLaXINr+WKnbeLPD
	 fHVXeCAL/3h7fLbQrwVnZWxWQVVjWPpRDb8mvlihcelnsk5XlFWUByI30wE/QGjW5dQrj
	 1nUC3IFPlBdKxGB1zlHm/pjHmWCUDJQaobq1qXpqnbTf27cAWQiBjYVXhdrVdmyVW5i78
	 uTrv82hGhDhddx7Oewc4ZPTpAJcC7I9OEUwG09p/2WQFVpTAhyR9wC+pKVMVNwoYFOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aRA9QJ9A;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F323F606A31F
	for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 16:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F323F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aRA9QJ9A
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cc758830601so5252365a12.2
        for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 08:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798648278; x=1799253078; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xxIgpiJxb7pvXlkCfX7JeS1W/+IKjJOD7S7QLs+rWaM=;
        b=aRA9QJ9AB9kkdljtle2om7yh/238RX3RtONKs0XA/1lrGlwcL+S0FcYs6neu7oZNjk
         V0o/VxCGlVurNtJOFumSLf07+usLLtI6jJZ3kYCqZwf9NSW5S4q2gxFJKTp5u6PSwWy3
         U9+esBkbR5eErZcXNDBoZNDCkSMh7DLAX8EWmOpkQmrJ8CDEh/O3+w4lupyCGGyM13/a
         0AnAbWUY9zKDT4xPohiqhyNBEbl8TQGPj8Bo5D6THwb9brZdiWmq5/hHIURSfH1EPLPg
         Y6kAOEJvaBpsQ0nWFn+VurImK1oXLR/VEgS4s7ZHunMtbYrtNKxqKUqcZdoLvqU8Lcfd
         RgSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798648278; x=1799253078;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xxIgpiJxb7pvXlkCfX7JeS1W/+IKjJOD7S7QLs+rWaM=;
        b=MhKCgQa5jyuLKW9y/ti9lA3jLRJ2czNU5f5Sy+vEi10pRE28gAHnMSQc6JipiMb8jR
         GRWp7sU6l1vMkI+D2iJ7DWZb03CdvjWI9/M3kSfNb01I98Mfs84MY1xnKcNwvRt3lOn3
         0sTMrHEDWg5WXEwi7Od+yuJQABQbhtHM0Aur5IVc6mM8gzXSY1jv2LzLFVAuNRQhfMK1
         mn1vkEarKWqgyPUwVSnQpKUngvEnPUsqgTaVYuuRxid3F0FRyqu8CU8zX4zGLk5y46VK
         FXTuGpuMg1OWQCE8uGzlzeMvcSID+BvYWd+ppW2/CSgWnfzKTudxyXqHRdma10eLxocS
         gyUQ==
X-Forwarded-Encrypted: i=1; AL+hErEysyPdKyTAEguSVfkcQ4D84wez/Sk5UG9ZeWi7RCMw8jojlIdQb3lyaSVCl+i4otyNaXClvowqIA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGjGcU1PNEmpeY91RJ3pt5GXAtvgcHAxHSJLt0AiCqDdnVdYg7l
	0pr0RIS0apyHtsnV/5A3muKqcZkfAPa7KAbdBQMCGc412jtAF0ER+oSIlNrksWNM
X-Gm-Gg: AZFdTZft2eAC6qA2NQMCvrlShC3LYBsBAAxfyF1G+E5fqvswSqCc4DtaorWpPRHjbLp
	bC3U1gOTkPx5F0ndXQTYjeZ3SENadUaMMD1z1o5t5ArWeh9RVk5a2MR+X6e4QUSSil8+5yovwkn
	kQSSfjGLtDCVP2NHdL4/pgoAH1kHt9EjUQKUzdfZ2Dy/mKoMdzYtQqcFxl/q35d2Zv5ohFwfYb+
	WYWWUkxzGl8q9YPjRka1FQn6YXnGiV4q4KNVz/3Wekj1zyKN1p07At+aLJ3g7ft6SdmePsRBHbi
	PyRQLunbvBmCSlhG1HWuPklYku/xeqQLfw4aGeB1p1PNKpS9KDU39wyH3SIppivy+qaThP8NWup
	PxQ8HiRR5qbsLaIHdFHyM4cZIIvaHVGEydI3F6nYUbOwG+Jfv7XnfK3D5hPTW8SEyg4ulYAVS7q
	2UOXRuEQIkv5gS6sl67UPdWDfFQVASpYyUA/0ObT4tK6SFAjMBwVdHM77oVh9V3slG5oQxvgZwZ
	wcjrQIrOND7ZScikjKOkKICqywbZscPoaF1yhi91LtRtP0fr8SA3x2AJUts+PBA2AoV8wEM1Cpo
	W+FTFo8xC27eU06pJgJdpi2d3Z+hQjLVd13jnhRG7R3gIESQvSq+1eeRVSZHPgsvnaIaJ9rYT09
	LyPT/6bvb//trd/2slxAYxt8TWCHqC190SxOhg/DY7LSWeY9TLYCCYVCKOhKcvcevfbqsCWY4lu
	CLckU=
X-Received: by 2002:a05:6a20:2586:b0:42e:1cc0:452b with SMTP id adf61e73a8af0-430dd41b2c3mr25147857637.33.1798648278094;
        Wed, 30 Dec 2026 08:31:18 -0800 (PST)
Received: from localhost.itotolink.net ([42.117.110.163])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce47a0ecf04sm7590768a12.28.2026.12.30.08.31.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:31:17 -0800 (PST)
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
Subject: [PATCH v3 0/2] KEYS: limit the work done by nested keyring searches
Date: Wed, 30 Dec 2026 23:31:00 +0700
Message-ID: <20261230163102.1899-1-ihopenre@gmail.com>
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
stops /proc/keys, which searches once per key, from holding
key_serial_lock during the searches.

Tested in a VM on top of ec4bfec84a86, also with KASAN, PROVE_LOCKING and
PROVE_RCU. Finding a key six keyrings deep and in the last of 150 sibling
keyrings, searching for a missing key and refusing a cycle work as before.
/proc/keys gives the same output for different read sizes and for pread(),
and was read while other tasks created, revoked and invalidated keys.
Unregistering a key type during a read was only checked by reading the
code.

An AI assistant was used to find the problem and to write the patches, the
descriptions and the tests. A reproducer is available to the maintainers
on request.

v2 -> v3:
 - Patch 1: no change.
 - Patch 2: rewritten. Drop key_serial_lock during the searches instead of
   sharing one limit between them. The shared limit could hide possessed
   keys and made the output depend on the read size and on the keys of
   other users.
 - Patch 2: corrected the Fixes tag.

v1 -> v2:
 - Rewrote the commit message.
 - Also count revoked keyrings, keyrings without search permission and
   the keys checked by an iterative search.
 - Share the limit between all keyrings searched by one call.
 - Do not hide -ELOOP behind -EAGAIN from another keyring.
 - New patch 2 for /proc/keys.

v2: https://lore.kernel.org/20261230131743.1916-1-ihopenre@gmail.com
v1: https://lore.kernel.org/20261229164916.46379-1-ihopenre@gmail.com

Lee Seong Hyeon (2):
  KEYS: limit the number of links a nested keyring search looks at
  KEYS: do not hold key_serial_lock while listing /proc/keys

 security/keys/internal.h     |  2 +
 security/keys/keyring.c      | 15 +++++++
 security/keys/proc.c         | 77 ++++++++++++++----------------------
 security/keys/process_keys.c |  6 +++
 4 files changed, 53 insertions(+), 47 deletions(-)


base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

