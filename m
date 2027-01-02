Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898174;
	b=RWAc9UFTjsQgAcTV/41HBs5ggRgbsmltwPCsHMU72Tz49ntsOORmua3N40JsRxvojq6V
	 oZIHxVL3bo81t80WXnVZe7W91EY4oadHyCYbI7Io2kX5cgPDHQyFHVHarS++jbW2qL1S8
	 UAi2HgXqFEaAOppxCRwh2D/Q7UGrBoF/dgnEulVB7RmXkdcM4V0ImQUffG87sIWGnQ0Or
	 oojzwAh/3gC3elf1URlRB5/KsOJ/5yB88+vNWguPIXTI+VoWf7eEHKV1Kmp63QxQlzFZc
	 w3K/cfR3VrSfx653KDpCV8d8BBdjq98kPbBJyRvx/maYWHf7hTG7ezPZxFX0YtDyoeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898174;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=SZNWc+mhyC3FlKNfMTy2jcMT6+GFWaHgOKHbFuzj28U=;
	b=vN14xFXybauS++CkT1/NWKvLKasBTiOQjgztWCgkZ36m+8MDC+iNo/pBcpHFD0YQ7G/I
	 zCNbKq1hDFkGFhmofRCC5Dyvs4NvNi66mC1AJ3oEz4bAlw9qyklwBomVOg6waqdVIJcFy
	 lcs44c5dJS/YIsMkkMTUCY84RL3n7TxMq0q2x8NvKtpUBTKZdkwqfcss8g2KKDxolnLHt
	 yVBuWcpqC+eqeBh0hOuZfNKg3XnEcAUmt1LH5A3jRbuh6v29crJ1qtdlNiQyOOknfwErV
	 rcW2+I8IHaa9lP7wFqijWCsoXkqlTa1HGzuGho7tJIQBMaNAaEF+zSLCzt2kZkdJqSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bigon.be;
	spf=pass smtp.mailfrom=bigon.be;
	dkim=pass header.d=bigon.be header.i=@bigon.be header.a=rsa-sha256 header.s=MBO0001 header.b="Cq/UmgnP";
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEFA2606A31F
	for <keyrings@vger.kernel.org>; Sat,  2 Jan 2027 13:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEFA2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bigon.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bigon.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bigon.be header.i=@bigon.be header.a=rsa-sha256 header.s=MBO0001 header.b=Cq/UmgnP
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4k1hzS1K5TzKnS0
	for <keyrings@vger.kernel.org>; Sat, 02 Jan 2027 14:56:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bigon.be; s=MBO0001;
	t=1798898164;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=SZNWc+mhyC3FlKNfMTy2jcMT6+GFWaHgOKHbFuzj28U=;
	b=Cq/UmgnPeu+AtdbBCUiiJ0Y3y+kgQJssA5TG+kL8zEZulNIWKvxCxN6bNLo6MAKC9akk5X
	2WNvnf+MRWPm+MAOBw4D7aY7AmF8PU/UP7dCjJyz7CWzhujzvymx/nYukLz97ffRGmLAhl
	fGQOvw6CQBY8m1iD7/e4TvdrvmPqfdnvmwbYGMlId3m0tA/fWtry9SR/drV+98axg6ioMp
	r0phnEs0hzVx/faoAHYH373V3s8Uipq7OLBfOJVEfbBiDNBs4cSzsq7MzFPQep2QjosfGj
	9YlYXtOrZdGipwxbLzE8/YtVVuQ45Ws+2LJScaCNzdD416J5PrktiW2kBYMH/Q==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of bigon@bigon.be designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=bigon@bigon.be
Received: from bigon (uid 1000)
	(envelope-from bigon@bigon.be)
	id 5fe27
	by eriador.bigon.be (DragonFly Mail Agent v0.14 on eriador);
	Sat, 02 Jan 2027 14:56:02 +0100
From: Laurent Bigonville <bigon@bigon.be>
To: dhowells@redhat.com,
	jarkko@kernel.org
Cc: keyrings@vger.kernel.org,
	Bastian Germann <bage@debian.org>,
	stable@vger.kernel.org
Subject: [PATCH v2] KEYS: DH: Fix KDF parameter layout for x32 callers
Date: Sat,  2 Jan 2027 14:56:02 +0100
Message-ID: <20270102135602.21318-1-bigon@bigon.be>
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
X-Rspamd-Queue-Id: 4k1hzS1K5TzKnS0

keyctl(KEYCTL_DH_COMPUTE) with KDF parameters always fails for x32
processes, typically with -EFAULT.

struct keyctl_kdf_params contains two pointers, so its layout differs
between 32-bit and 64-bit userspace. ia32 tasks enter through
compat_sys_keyctl(), which converts the structure, but keyctl is a
"common" entry in syscall_64.tbl, so x32 tasks enter through the native
sys_keyctl(). keyctl_dh_compute() then copies the 44-byte x32 structure
as if it were the 56-byte native one, and the two 32-bit pointers are
combined into one bogus hashname pointer.

Use the compat handler when in_compat_syscall() is true, which includes
x32. Plain DH computation is unaffected, as struct keyctl_dh_params only
contains 32-bit integers.

This was noticed through the keyutils test suite, whose
keyctl/dh_compute/valid test fails in the Debian x32 builds.

Reported-by: Bastian Germann <bage@debian.org>
Closes: https://bugs.debian.org/1159840
Fixes: f1c316a3ab9d ("KEYS: add SP800-56A KDF support for DH")
Cc: stable@vger.kernel.org
Signed-off-by: Laurent Bigonville <bigon@bigon.be>
---
v2: Drop the testing and tooling paragraphs from the changelog (Jarkko).
    No code changes.

v1: https://lore.kernel.org/keyrings/20270102120229.165444-1-bigon@bigon.be/

The keyutils keyctl/dh_compute/valid test now passes on x32.

 security/keys/dh.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/security/keys/dh.c b/security/keys/dh.c
index da64c3584..7c877b9d8 100644
--- a/security/keys/dh.c
+++ b/security/keys/dh.c
@@ -4,6 +4,7 @@
  * Copyright (c) 2016, Intel Corporation
  */
 
+#include <linux/compat.h>
 #include <linux/slab.h>
 #include <linux/uaccess.h>
 #include <linux/scatterlist.h>
@@ -303,6 +304,13 @@ long keyctl_dh_compute(struct keyctl_dh_params __user *params,
 {
 	struct keyctl_kdf_params kdfcopy;
 
+#ifdef CONFIG_COMPAT
+	/* x32 uses the native keyctl() entry point, but has 32-bit pointers */
+	if (in_compat_syscall())
+		return compat_keyctl_dh_compute(params, buffer, buflen,
+				(struct compat_keyctl_kdf_params __user *)kdf);
+#endif
+
 	if (!kdf)
 		return __keyctl_dh_compute(params, buffer, buflen, NULL);
 

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.98.0

