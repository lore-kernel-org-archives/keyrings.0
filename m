Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=140.113.166.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798499675;
	b=JFiCwXJA6KjDo0/dOJHVRhxhXKw3I3G+DJfuPsSX1OUn6Eoy5HLr8x/Ib343jIsJUD6U
	 bMwyBGOgyEoCOVMSt1oXlLi3hH27cBbwWLUAigDVe5tn0TmCznbNpvTJIJ+if+/Ydh4fd
	 qC7fmtf5DGVn+uTg1YsbVy8/L6ovGH+pR4pCPNMzQGI2FjtUsmwgDubmW/kztmzL55a/1
	 gknYRODnYKe9nGeLcWTYnZb2KXn+9i2E+ZtnW4Eluu0HJCbVLxduQtYKn1f5UCYpR9He3
	 ILC9Rx5xTCX9eU1YzZS5WmZG+r53RZzs0MK/E7CvqMpZ4gb7lmy8Dpo4n1NvdtiHxwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499675;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailpolicy:X-Policy-Status;
	bh=wS2jlelQjyOYn4vEKdP2sBl0ydlcoQ1jmtORrPXil8I=;
	b=2ORm0OzP0kxTlSZ4C6suPUAfYjAlgGGbqVT4vyOICkBqzIBwtAtnnFmY7OBi8H7Y4khv
	 nsf8q45XOTUU5izpxSHfEocfU3EAckZmVyxS3ttX5XykbQSw5dRuMswIe2Zu2lXAyjq7F
	 lTpPqVNs00u1bPaMlBA/ObU8Y0RfybQlHbi+NuUCDhundYUbuaeFGv/91HTFV4WcyrsVl
	 fxjTQDP5EHXupo2Sr/1iOUXOnW+hncGNA/REyF0t4cJ1S778LPnT1fJIggiXsIOxSaOAo
	 7QtyT3uAuWd4Uro1XgEd4DHJj1hJ4QvK5d6CoVMVdJXC670eQvJyhXvMQACiKe3444g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.nycu.edu.tw;
	spf=pass smtp.mailfrom=cs.nctu.edu.tw;
	dkim=pass header.d=cs.nycu.edu.tw header.i=@cs.nycu.edu.tw header.a=rsa-sha256 header.s=20211117.mailer1.cs.nycu header.b=O6OTsB++;
	arc=pass header.oldest-pass=0 smtp.remote-ip=140.113.166.8
Received: from mailer2.cs.nctu.edu.tw (mailer2.cs.nctu.edu.tw [140.113.166.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF97606A31F;
	Mon, 28 Dec 2026 23:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DF97606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cs.nycu.edu.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.nctu.edu.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cs.nycu.edu.tw header.i=@cs.nycu.edu.tw header.a=rsa-sha256 header.s=20211117.mailer1.cs.nycu header.b=O6OTsB++
Received: from csmail8.cs.nctu.edu.tw (csmail8.cc.cs.nctu.edu.tw [10.1.9.25])
	by mailer2.cs.nctu.edu.tw (Postfix) with ESMTP id A912319F3E0;
	Mon, 28 Dec 2026 23:14:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cs.nycu.edu.tw;
	s=20211117.mailer1.cs.nycu; t=1798499660;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=wS2jlelQjyOYn4vEKdP2sBl0ydlcoQ1jmtORrPXil8I=;
	b=O6OTsB++Bm7QpBTJtvASpC31J2lTYY6ctTITNMytEL0kxpcWR6uSkakyCp7OCsbqAz4GsX
	jUvYEE075Ql3yYzsQSrcEkUfg666jLUJgiIU7jdqQMSGJdk23j+mhMQjr8dmiPm/hO0iZf
	N65JwERt0Vg6jt7enjFIgNT6106UtyM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=cs.nctu.edu.tw;
	s=20191018.mailer1; t=1798499660;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=wS2jlelQjyOYn4vEKdP2sBl0ydlcoQ1jmtORrPXil8I=;
	b=a/FRZCdm4Yf1VP8w6Vv31CcPkYo32gH8QW+Zw0pSECpMbyvrlzNsEmzHFpPeSjwnmC5Gi5
	G7qmdLYb4d+mLXmfghlodvTpR+VkkFOcmNsrItlxxVN9b0mUJagBIvYNJ/mg6+OvRn7C1m
	j+vrJEpbovVEy2Ol4z4gQ7IJCQrzxnxyF2rQyplaYBLkUaGFcVE70PyCaoNFhXIzRrQHpL
	Q4m1Xpf5yqEg+OJCCkyR7mic3TBpI7Mcie7GxgufQYP08ydYVOBSi7OVgo+tXnm4ehAX50
	yp5HS1cROPYk8c2I1bt6He7cEGjDmTqdt84iYKIMMP/gaXYv/jZZqUDP9AFEeskvnvCbqI
	x9mQeaMDqyY9fz3o/yjKyl0qVSA1r2hh4Bo+p0FwH1XwvbGEH8o4AUIDGpbuoutuoZxAJB
	cJfVeoc2+iAIJ3+qLwl9UvBhUq2ynRhetkNxvMlJNmlS2fBdwgQA2xfoeLQlotA8gKsQHA
	gKC6u90jzbezvXLEqevKjGpPtuugxIX0J4aSYBPLPYi8mKlJwS3wySIS2bBUsBdF87pZF3
	IuJg2xpmSrOWTp2WU/OviPhpIfo+FD93R8w3M1o5ighfzasCpu1VG0b8Lurjm3Foj/dxGh
	CUvMrUPMMcx6gEyvkhceYoHReyYJcpZLF1+3GbSKk+qEPFdH5L8+s=
ARC-Seal: i=1; s=20191018.mailer1; d=cs.nctu.edu.tw; t=1798499660;
	a=rsa-sha256; cv=none;
	b=gvWR75wgSqPyTfQIisX/2hRfr3ReppQgjj1BPFzbOQA+i4jqJIPadpsCqjXu+VBZb2z2b4
	9uYFz5+wdbu6VybsYcIBQAtaQ/WO4wLiAFkhDyxkivyoKux3Z/GzY8WL4K1JcYDlqYH52B
	PsZe2kFzI7oFDqYOwUY8TVfXOh9PN0fKBebxEn18BrgiwkNAwggJ0C6Ex3TdPPW/SWpRvh
	0c90CjC5tICoNWZjQS3+1DLWfqMMGFW1tcgacmPWhujp5fSZO+aMPnfy7aY6DUnCJGWh5c
	4hxC5finR4OoTp77AEvxw0+GU2dM4ChShnROG06cCiA0PbQwuCbiOhj8sw8mwjAN2516JR
	RCY6Yczi1xo+WR16CX7lfMW2YIUgrOE6/6zb92Lamxs1P3abv8EOXv24u4cwRPCKEzOgR1
	HdRcciCdirVTnVajIlOCC4EqQ1D+I6N45IE+VY4JYSJj62WZlGn3voCdea55rEAd0Jn6SL
	XIwXXC5GeOTzXXy4FMqvVau64fJRQbwJW332iW/tSCBENUGA7o9+J6Y6/L8tA5AZ4PppKT
	WvL0mdcHjTWUZ8ZvuXL703yVPJCvyrsX6s+IJfkcJCofJgkXZBeeU74d1EG2mOAQ7QvQOP
	l+6f67WHqYGJa0yYebKsv/wPmgFPocGHEj4cEae2NZvRzFEn56tfI=
ARC-Authentication-Results: i=1;
	ORIGINATING;
	none
Received: from localhost.localdomain (unknown [140.113.105.19])
	(Authenticated sender: hctsai1006)
	by csmail8.cs.nctu.edu.tw (Postfix) with ESMTPA id 786C37FC59;
	Tue, 29 Dec 2026 07:14:20 +0800 (CST)
From: Hsiu-Chi Tsai <hctsai1006@cs.nycu.edu.tw>
To: jarkko@kernel.org,
	dhowells@redhat.com
Cc: corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	keyrings@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hctsai@linux.com
Subject: [PATCH v2] Documentation: keys: fix quota description for process and thread keyrings
Date: Tue, 29 Dec 2026 07:14:20 +0800
Message-ID: <20261228231420.1992325-1-hctsai1006@cs.nycu.edu.tw>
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

The kernel allocates process and thread keyrings with
KEY_ALLOC_QUOTA_OVERRUN, so key_alloc() skips the limit checks
but still updates qnkeys and qnbytes.

Fixes: 7e047ef5fe2d ("[PATCH] keys: sort out key quota system")
Signed-off-by: Hsiu-Chi Tsai <hctsai@linux.com>
---
Changes in v2:
- Shorten the commit message and reword the quota paragraph.

v1: https://lore.kernel.org/all/20261228200249.1455524-1-hctsai1006@cs.nycu.edu.tw/

 Documentation/security/keys/core.rst | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/security/keys/core.rst b/Documentation/security/keys/core.rst
index a60b2f7..305c76b 100644
--- a/Documentation/security/keys/core.rst
+++ b/Documentation/security/keys/core.rst
@@ -179,8 +179,8 @@ The key service provides a number of features besides keys:
      files.  The root user may also alter the quota limits through sysctl files
      (see the section "New procfs files").
 
-     Process-specific and thread-specific keyrings are not counted towards a
-     user's quota.
+     Process-specific and thread-specific keyrings count towards both
+     quotas.  The kernel does not enforce either limit when allocating them.
 
      If a system call that modifies a key or keyring in some way would put the
      user over quota, the operation is refused and error EDQUOT is returned.

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

