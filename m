Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=140.113.235.121
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798488176;
	b=jlJpyDl53CUOxf9JKkvOqKGKvHU4c7i2LXVsf1m6RX9oFfWYAn8zvTRq0xz4iZCgxMja
	 gPghPNwd5iJDocvgztXJN6hWT3ahN7xS+OPOpmlxxP0AdEoazncc7CtoiydrDqSHI1Zn4
	 ctkfByQBc0Oim+pjCyjsnJK/QBMgEsF0C6oow6x2jknzLjgeI1pSDpAao4mbC7zqGffMJ
	 HwvoIPsWvfDNPt0GznE7rJJxWdsV/xWOX8pjgoHwu+dES+VlJH0pB0w7RaVXp7jb4XKj8
	 bd7pYZnJvt1vWuKvZRJbgVJfhQN7EyASyxYZfYrVBxn25ZF98lSf5aKGOBOXrOpDJYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798488176;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailpolicy:X-Policy-Status;
	bh=y9JYrYSv2KjNv8A+XqeU4v12I0FT8QFRrIgSFhEDyjU=;
	b=u28J1GCBKZHKx3Bx3cAkgocmpZ6XaZ5oKgBux+xJK0fMphzOt5oqOu70Trzwz+sHv9Q+
	 Edr/2Cotx9KjxVgZtG3V4Kp5cdElcWr3WP30NKrAxKU8TI4BO8xFiEu/xP+l289OasQDC
	 x1QILRi7NhH1O0vtpNUQMHS9Shijcfa5uvvRpYTUcuCwIyrw+V83w39LVOU3K6pCERBpg
	 /AaYylNv9SRVvzB3JYHEjtF3cuz1qf0ZsiCHcGUHxxqO/YhA846Xc6aHIrkFtcgs7zrMX
	 /zkOJaKQahIhawM3nnNIJWj24WHG/1aGnRvRbPqqArUb/D+Ncg0FsKRqnQQwLwqSEWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.nycu.edu.tw;
	spf=pass smtp.mailfrom=cs.nctu.edu.tw;
	dkim=pass header.d=cs.nycu.edu.tw header.i=@cs.nycu.edu.tw header.a=rsa-sha256 header.s=20211117.mailer1.cs.nycu header.b=cemQQg1a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=140.113.235.121
Received: from mailer1.cs.nctu.edu.tw (mailer1.cs.nctu.edu.tw [140.113.235.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 758FC606A31F;
	Mon, 28 Dec 2026 20:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 758FC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cs.nycu.edu.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.nctu.edu.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cs.nycu.edu.tw header.i=@cs.nycu.edu.tw header.a=rsa-sha256 header.s=20211117.mailer1.cs.nycu header.b=cemQQg1a
Received: from csmail9.cs.nctu.edu.tw (csmail9.cc.cs.nctu.edu.tw [10.1.9.26])
	by mailer1.cs.nctu.edu.tw (Postfix) with ESMTP id 8346C1840A4;
	Mon, 28 Dec 2026 20:02:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cs.nycu.edu.tw;
	s=20211117.mailer1.cs.nycu; t=1798488169;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=y9JYrYSv2KjNv8A+XqeU4v12I0FT8QFRrIgSFhEDyjU=;
	b=cemQQg1aEUSK4XkmjYTvyVrp1bBeMM/yqCpXDt7n6unw6awXiqTqQ7Z9xyQSdUxfz0mTmo
	MQL2LdDaYAksoxvf+jXu/TVbTTmi2jrpZWFCrSB+GZ1xERwOLKbE0pX9fs+8GcL3UZ13GJ
	hxs5kgBtzhKW3gnHjSgqxG2y/YRHmdw=
ARC-Seal: i=1; s=20191018.mailer1; d=cs.nctu.edu.tw; t=1798488169;
	a=rsa-sha256; cv=none;
	b=2QgQ3l4Yn586TWub0LNPxgUDUEBPZ243mxHE2G5KSE5E1nKhvyKrUqcMffHoCLC6m6qOyp
	7SV0zHi5HI0Yortp23h/8nhC2Gtie9KoZ1Yw0WHmDhMwDTwoPHWzQn5bLlUahX4yDRIr1v
	+lDlc0PoqwNpA9/HlGjGsRn+1zbEEBRqEikAcM/z5uKmvVXG1BeakQqn5EoT+khsH0DFQF
	31WD61wTN0VfO4iOndNlqsozLZulTvyUCpq/NX0EprPxeR9lD+S2IFD+wue4Bm83NOdOJB
	m9FlhjNBROPYuWA7UzA5l2nfGJsvMOsr4vEuWJhtOMWzBSE78AYuaLLtb6MQLSTDCuflT/
	wzn9DH0qQ+zrLQJQdMvkTGIo6AJhZURDmSYvKKbYRls5W9kvFsQB5xgDQ42pKsgZ9l0eij
	7hIzR7cBIT+R/Ve9e4/C/DCPaVtr7Lofhe0OowtPun5Nlh9a+8cLj4latcCvgQfYRJmZpH
	3PUVAQcUe4fyDBDzs08/TX44DVXOKG21l1ZH310B8LvijeRl/ZaMeuvczp7pxfut9vBUhW
	xf7uPTD0vkvddnq3UHBQhTYBObVcu4+SgfLqtWeLqKDZpv6U5/04kTEoy8XY3zhY99mXN7
	GH9P/LsBjRCKhXS2+MJwasGVNZqocBrOWdclJuRTYiX5Hed8THLuY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=cs.nctu.edu.tw;
	s=20191018.mailer1; t=1798488169;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=y9JYrYSv2KjNv8A+XqeU4v12I0FT8QFRrIgSFhEDyjU=;
	b=mXlRzvMpExNC73cZy6h7ZAxkQHLCG6JmuyDcfZx7hud5KymOhl34+9FPT2ulom+Xvy4DE8
	YaFD2VHmvUOopbp0Ym/m6cbAddcJX1IgD6JLSKd4wJay/X+lDuWoIYEEogqFY7hiS1duzU
	8kq4esiA2kbNRwmjk1VfGa6obOe65/8/KmR6KoOOlgjwefxaru8wPJEgE1QQmljAfcYiw0
	WGELaXkHaulpPYuVifDdzW6JznkeNzelL+HD5A0Bg+fP9e0S8rXk3eKftyanac/Eayrh4/
	AMESNCFuwNfXYTidtoS+gkkD+U7biWRlCb6b6ImgcHlNvOTd1PmCZO1XffaRo0RuscFBsZ
	Y4it0woLDT3dQ5VRNyzpXz94IR94usxCbcKcL6iEVeNapUzD5umOYw17PgpKCPEF0wB1k9
	SCahx5NwZmRz1xn5QNo2JEkjlOratlxnsnHeYJSFjMnYZ590u4FRO8irYDAXO2cdCVRho+
	+9+g7tU9wFedhmvwboizvOP5P48QlM3WFYTck15oGsQ9D23BHIqaxBNwSc0sKxHX38dO9r
	I9kBWm07HMiCf/0Rk7UwWpq/LxECP+kxkraUZuyyDCsGUXhlkFopkf2ifYS4eE/T+RvN0/
	qC+a7+fbewuXOCXjncl8W2CjTrb+pVGC82vcqBT1WsY+cJlUrWIIU=
ARC-Authentication-Results: i=1;
	ORIGINATING;
	none
Received: from localhost.localdomain (unknown [140.113.105.19])
	(Authenticated sender: hctsai1006)
	by csmail9.cs.nctu.edu.tw (Postfix) with ESMTPA id 519B713F64D;
	Tue, 29 Dec 2026 04:02:49 +0800 (CST)
From: Hsiu-Chi Tsai <hctsai1006@cs.nycu.edu.tw>
To: dhowells@redhat.com,
	jarkko@kernel.org
Cc: corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	keyrings@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hsiu-Chi Tsai <hctsai@linux.com>
Subject: [PATCH] Documentation: security: keys: process and thread keyrings use quota
Date: Tue, 29 Dec 2026 04:02:49 +0800
Message-ID: <20261228200249.1455524-1-hctsai1006@cs.nycu.edu.tw>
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
X-Mailpolicy: cs.nycu.edu.tw
X-Policy-Status: accepted

From: Hsiu-Chi Tsai <hctsai@linux.com>

core.rst says that process-specific and thread-specific keyrings are not
counted towards a user's quota. That has not been true since commit
7e047ef5fe2d ("[PATCH] keys: sort out key quota system").

install_process_keyring_to_cred() and install_thread_keyring_to_cred()
pass KEY_ALLOC_QUOTA_OVERRUN. With that flag key_alloc() skips the limit
check but still adds the keyring to qnkeys and qnbytes. On a 7.0 kernel,
the key count in /proc/key-users goes up by one when a task creates its
process keyring, and by one more when it creates its thread keyring.

Fixes: 7e047ef5fe2d ("[PATCH] keys: sort out key quota system")
Signed-off-by: Hsiu-Chi Tsai <hctsai@linux.com>
---
 Documentation/security/keys/core.rst | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/security/keys/core.rst b/Documentation/security/keys/core.rst
index a60b2f7..76a5a4f 100644
--- a/Documentation/security/keys/core.rst
+++ b/Documentation/security/keys/core.rst
@@ -179,8 +179,9 @@ The key service provides a number of features besides keys:
      files.  The root user may also alter the quota limits through sysctl files
      (see the section "New procfs files").
 
-     Process-specific and thread-specific keyrings are not counted towards a
-     user's quota.
+     Process-specific and thread-specific keyrings are counted towards a
+     user's quota too, but creating one does not fail if that takes the user
+     over quota.
 
      If a system call that modifies a key or keyring in some way would put the
      user over quota, the operation is refused and error EDQUOT is returned.

base-commit: 902b6b938e50b59e47d86d701f9ad36f24d57a48
-- 
2.53.0

