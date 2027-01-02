Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798890325;
	b=gVv1NaDSvTiUymEhhqqNmYstOYWWQVkRqEYm8v2/sYRuNYTryDmm9lcYdY59WJx4JDPY
	 VW9TN9CDc0woCIT+j35b1YWHk/YhJBrQJxgIj+xpdjL9MumY/Qfr0D/v8iM3vJH4cQArN
	 Z86TNSPMVwYeLeqyGJOOd+w7HOntymTvHt8HYpY7HXF8caasKgVMTsfNHHEcRncC8IgAU
	 mHlfCMQhfu0hZpJVhP804BVqBFb0Yx0XtzQPjn5UUy2a5xc44C8jxcgOQRpnWHoCZo8t2
	 fFJyLPzhxxTFF6d319/PX/w+hWXpAFJEH2Mp4KdRA6WkfASzIHZlOWHHHNOiw8ipvEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890325;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=HiB0d1KSm6kZYxmkrRQBJ/EiAu/ckC2ePXAia2wnRZQ=;
	b=CmrklLHeBla3yc0gl+Gpwp72V34Ype4M4Cav8JvfudFUbqEBzFRBjaGJv270BbwdS32Z
	 vJU6OFGXKliS3tu+MaGdlPvXf9I+zCc6ka6Llsou9FwRJJlQ63Yvl7Rz1YmzYM0wisn05
	 DWLiFwfaqmRRXpAfz1193HkgJDgGC072jcF089wsxx/HeuJ1g2I/zamUXu+RgWVLWnAqL
	 7lHwWPxYKL59Rxx/ipy4oZgpawaRZ7kfpW5YN7N96g5IGV8ISdjcE/1OC7QuPfUsejEwH
	 dZY2psYpKcW0aMfF3P6gq8YV2DJ0VHr9b9tYgMgFNwai5cgA79ZuM9HdcnrpOsTwZtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWwjBLcO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF491606A31F;
	Sat,  2 Jan 2027 11:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWwjBLcO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798890324;
	b=jtiPwSc2sQPv9OJbH/XDPlYk12e/Tx60rnlr71SBa47cCHmpBs17rk5c9Z0lO+korDLx
	 /tHgUV1JG64Rm2K33g0ErHiT097Tbht2jdEu9VBBtbf+9pMdsQzQCgM3uBXnhufKZLE9a
	 YFFxJmn3KSIA4hTH5h+7c8V+1Z5+DBkQl6Vn1Aqgou1mwC5d8lfVGEeqaqRRl48JkO80e
	 bwwB8+U5ev/Dv9b69GQcyHIjD3IFrMD2PMfkjl1jh8DLQIumSmB3jwgcM8C4VOCVR78Nn
	 Yy/r4XKCa+6nrgR3Y92PHOLxqCBE359dlcK08ZK7RuN6tPQvERutD1ybLPg4F1f5Z4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798890324;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=HiB0d1KSm6kZYxmkrRQBJ/EiAu/ckC2ePXAia2wnRZQ=;
	b=IyPR21Ifg+SVr6t8GnerJCasU8xObUxoTtC8NAIUME6VjTvyTktD0uLH5vdOBOirVvKj
	 FYG/9DOYCoWYY40ceOYS14mxtgKm03L5ozrpYVb4DwOu0GxY4IMtfgKnYWQZwgB2++MD4
	 szhb2K8deXTJjS42P//Kasx0t7a1xaEtKJk3Kdeg8m3edKU/uF3lYkwsxpTX/hbpKA9K5
	 vJg91SIHPiapkewdlOPwjdyXxij8QMQRUGWzqUAEx47T2/2oYFC/2xHhiI6x3GysOce0z
	 EDc9oin17i+nD2nKxJuSGNsK0iqCVEKGGQO0Y4QivdwFT9j/NKDKPHX33iuAgrLJVnw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 32EA51F000E0;
	Sat,  2 Jan 2027 11:45:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798890324;
	bh=HiB0d1KSm6kZYxmkrRQBJ/EiAu/ckC2ePXAia2wnRZQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=PWwjBLcOhclwFQRsGPnjphIq01uRY6prmM50FW9PyGzEWb9pBclSj0zjFLkA+dI3U
	 b4K2X468O7qOypSftf+ohsaJF60BON2DSFJS7V3Q/u29QgBx1AUuR1Gx+sg7ypwkta
	 VSlvRBg4L6EpmUGK6vFOIEU3sfxQ4VJHZNZ4UYky9oe1UKoP+V+m76Ml5hOLpzxRrV
	 g+92zeMdIdFKxVOaBg2PN0N9FBlmTnPU+khf2uuCDoYo0xpxKetygwFuA2yOE0AP/V
	 ljxq/UAN3OlRFzaB8ncTlSawuDsUvHQdltMcDNNyp1Q9xEoV6gfVtRTiWHJjzZ4je+
	 ZwJJ2B6WpoY4A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8D0F859553;
	Sat,  2 Jan 2027 11:45:23 +0000 (UTC)
From: Emir Faruk Topal via B4 Relay <devnull+topalemirfaruk1.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] insert-sys-cert: fix certificate comparison and
 System.map lookup
Date: Sat, 02 Jan 2027 14:45:22 +0300
Message-Id: <20270102-insert-sys-cert-fixes-v2-0-7dde0f044c1e@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAFLjOGsC/4WNSw6CQBBEr0J6bZv5kICuvIdhMYwNtJFPppFIC
 Hd3Bg/grl+6XtUGQoFJ4JptEGhh4XGIYE4Z+M4NLSE/IoNRplBaGeQhGjPKKujT0fCHBG1ZXKi
 2hvJGQ3SnQMcjqvfqx/Kun+TnVJYSHcs8hvUYXnTK/dtYNCq0tXE2V85Tmd/a3vHr7Mceqn3fv
 wzav97MAAAA
X-Change-ID: 20270102-insert-sys-cert-fixes-3879eb32e4f1
To: zohar@linux.ibm.com, dhowells@redhat.com, jarkko@kernel.org
Cc: linux-kernel@vger.kernel.org, keyrings@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798890323; l=924;
 i=topalemirfaruk1@gmail.com; s=20270102; h=from:subject:message-id;
 bh=OCrEjFZGezdsaJ0tadYvwhmwRZpccstPoWYol/PkoZQ=;
 b=VFnk7DZglqNOqOi0mk6xTIVqey0FC6vNK5ODAFHKJGWTz0vugPkz6xTL9eJZS5Gj2YVJtxn4t
 0w5SIWGHx6gAxxczETBUEIeoaQQwfkxmRlBMuAgZdK6MXXpzqS40+jU
X-Developer-Key: i=topalemirfaruk1@gmail.com; a=ed25519;
 pk=sJyGqxY2+7IhwfepHMbk+wkQRiIqWUk3jbsPfB4XWlc=
X-Endpoint-Received: by B4 Relay for topalemirfaruk1@gmail.com/20270102
 with auth_id=2091
X-Original-From: Emir Faruk Topal <topalemirfaruk1@gmail.com>
Reply-To: topalemirfaruk1@gmail.com

Two fixes for scripts/insert-sys-cert.c:

- Compare stored and new certificates with memcmp() instead of strncmp(),
  so DER data containing NUL bytes is compared in full.
- Match System.map symbol names exactly instead of with strstr(), so
  system_extra_cert is not confused with system_extra_cert_used.

---
Changes in v2:
- Update author and Signed-off-by email address; no code changes.
v1: https://lore.kernel.org/all/20270102-insert-sys-cert-fixes-v1-0-3b2a340ace84@gmail.com/

---
Emir Faruk Topal (2):
      insert-sys-cert: compare certificates with memcmp()
      insert-sys-cert: match System.map symbol names exactly

 scripts/insert-sys-cert.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)
---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270102-insert-sys-cert-fixes-3879eb32e4f1

Best regards,
--  
Emir Faruk Topal <topalemirfaruk1@gmail.com>


