Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798891361;
	b=k9J4xAHDlDhrpdZznGDxy4wOFMVg2WnnNuLGHsRDWviewbI6bb3DgvJT8B+otV3A7PQR
	 SIqYUKHbAKKRERkN4G2hobOhWuQk4p5yplOXjt/eB+zDVcLatkSYdoYZRkg9nJ15wzwA0
	 zDByJEsE3PlZHgW8JAJnLYpCbaw1PNY+bREtSb35kfzTjIltUpwhptQXabUXvIljmOM3U
	 TSMAphn1X72gWiRy0zxyrfgU6aRt+9LfK+G2Nc8wjwC3dplGzFLEBugH27Y8JyvW5PmWq
	 6UYg9b/WqYBD+6dTjFVG75BnxA1G8FnXdHX5i9NIXgIaIT0b95CElsoVKLzsCLu6Eag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891361;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=bO80U+iq8mfuP03AK1LLbSwGkQc6h8RTk6HeRj6FHDI=;
	b=op4XhUgwsSFNf58GNBginMMMIqAmwLrorfilCV2BjF5SdL8nPrCKu9dcDc3kxwz0Gsiu
	 lRd+3Vu2toxAYRyn32w28uGxAWccut89QxBw54gGo6selMjhaa5BFwrcALfGF62rnc5gV
	 a+jqrWyR5btOSeu9twulxACEJBFb1p4mXcJosBazRnuUFsgN79D/XL5DM5ftKzc6dVVwR
	 sZhVhrY0l0iCBSSWWnZpwdKngZhXu9rBKfnmfHZrxnMLy4A8x6o7AZd/X3VowjY4UcGrn
	 QYwfsC/f58ybWUPaPF5jGv8RtvFaemA+565dkTtdF4sjjEOC7zOZISWa2/eXy84VSnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bigon.be;
	spf=pass smtp.mailfrom=bigon.be;
	dkim=pass header.d=bigon.be header.i=@bigon.be header.a=rsa-sha256 header.s=MBO0001 header.b=utlWf8Ni;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE93606A683
	for <keyrings@vger.kernel.org>; Sat,  2 Jan 2027 12:02:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FE93606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bigon.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bigon.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bigon.be header.i=@bigon.be header.a=rsa-sha256 header.s=MBO0001 header.b=utlWf8Ni
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4k1fSR3QPGzMlt7
	for <keyrings@vger.kernel.org>; Sat, 02 Jan 2027 13:02:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bigon.be; s=MBO0001;
	t=1798891351;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=bO80U+iq8mfuP03AK1LLbSwGkQc6h8RTk6HeRj6FHDI=;
	b=utlWf8NiYxfKAWWNXd0LcbSYi/sXSk+MuJ8i+NBqy20sfBUqKJna0kyEx6WMz6WMR11HSc
	DOftgpTzgoenyHtnL4TXfpCNIo/el5SzjwtHdTakhVHqSqada6W1ERghwbExCam6WJzuvH
	pB1Ey1rGMzR+ZX7jFeWZRqBFjkG9d1xAwxdji+LoKZOi+k70JpuoU2mTR0f86Ru1As1jns
	ed1/7bECWmbmh9qlziSgaa8XX6oLEtVaYOFuJ0j/ps/a9TKfmw208CaWiMQuPD4GaM5vnR
	iH3GW7jPxeeMwOpC3eb30BKIy0BamXWMuDzMIpM18UWICKBpl0WrAf91j7GI0g==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of bigon@bigon.be designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=bigon@bigon.be
Received: from bigon (uid 1000)
	(envelope-from bigon@bigon.be)
	id 5fe7e
	by eriador.bigon.be (DragonFly Mail Agent v0.14 on eriador);
	Sat, 02 Jan 2027 13:02:29 +0100
From: Laurent Bigonville <bigon@bigon.be>
To: dhowells@redhat.com,
	jarkko@kernel.org
Cc: keyrings@vger.kernel.org,
	Bastian Germann <bage@debian.org>,
	stable@vger.kernel.org
Subject: [PATCH] KEYS: DH: Fix KDF parameter layout for x32 callers
Date: Sat,  2 Jan 2027 13:02:29 +0100
Message-ID: <20270102120229.165444-1-bigon@bigon.be>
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
X-Rspamd-Queue-Id: 4k1fSR3QPGzMlt7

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

Tested in QEMU with a small program using the SP800-56A SHA-256 vector
from that test, built for amd64, x32 and i386. Before this change the
x32 KDF call returns -EFAULT; afterwards all three return the expected
output. Also compile-tested with CONFIG_COMPAT=n and with
CONFIG_KEY_DH_OPERATIONS=n.

The analysis, the fix, the test program and this changelog were produced
with Claude Code (Claude Opus 5.6).

Reported-by: Bastian Germann <bage@debian.org>
Closes: https://bugs.debian.org/1159840
Fixes: f1c316a3ab9d ("KEYS: add SP800-56A KDF support for DH")
Cc: stable@vger.kernel.org
Signed-off-by: Laurent Bigonville <bigon@bigon.be>
---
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

