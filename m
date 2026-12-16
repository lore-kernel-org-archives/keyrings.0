Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452485;
	b=xoYIYSSYtGxMbCSvnN4csIXf0MqUYiC6mBHz9LXyFMEF6jCqz0NgkTEcScB3PDfQqDKk
	 2X2yLPrC8smecHN9DfpPmJYA1X/KcywR37Qwd+nmSpKQ+/05waqqnpPIDYPaJuGg6tkP0
	 niWMSXNp68oZa1IHrsaapaM3h+arY6HcbzbfiU3TKSxNku5UFQpWTGY66zaGoImCijKHM
	 LA6zXRjfBYTFEZOGyApBUNHc8sWBqzFQLYAkg0Pxqw48W/UM7TRxBDg6noYHfClvfNjGy
	 /Mi4aPu8eho7zEZeq24JIKaraXY13hxmKMLzDf5IdOtaTZasEVibVGk/Gs8HWLF8nrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452485;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=ydbj7z1LlbjFbLsU/W3q+ycHuul+WLe1Nzk8gpgzH7g=;
	b=453Uq9sNU1o2etFYTFTcPiHPabrQtiyb5MjFtR4GGdFOrA5Uw9GHY/ineE5nh622qrY2
	 A6JXJbcdrnN4dJ86gGxHgKcR+GylikouuiH7LNNnwb9IkyWxqQHcOAb61VgCbq9WyPcqH
	 PGRMgEjpoWnID4qrPCv5jcpSV6FnbUswVop10bPPS+8rNm4Zyk2vFdke9O40MUNcOyK3G
	 lzdV+zPAHv0tihcrSRrNfjiieLiX2FtY7ZiahdB2d7WoRc3kMvCM7+HQM3qbxH89ofFCP
	 9qv/4VbtVN1fPX6CQAxnbzdGtdFS3O1kO9/6Hz/XwS+PflPT88TVmQfq68V5/rtKpug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=bmFa1IDo;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uRDx3RBm;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0606606A6B0
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 20:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0606606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=bmFa1IDo;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uRDx3RBm
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 505EF13007BE
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 15:21:21 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:21:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797452476;
	 x=1797456076; bh=ydbj7z1LlbjFbLsU/W3q+ycHuul+WLe1Nzk8gpgzH7g=; b=
	bmFa1IDoEQZMnNy3qPRhb68vd1+LwCyuMgC7oax4lzgs4sSe1kC/M5rOiatpJ8CS
	sDW2YHAStyiGxcXTknGPQBNZOWFKWPfkoLSXzO3VNF0B3Udff4Zsd63A0A+34z1T
	Avs0yImZybNqeElIvX/zWEt0Ujbaqg/hrvNbQMGefzMj4FvjIWI7pebJ1i2rwlHQ
	o9PdwHjJ25/yY/lO5HN1LdBtQmjQxsFosPpHNHgUapJxNhuzxcJQG9WtRtSQxIbo
	p/IfTngWvt+yWbZtfJZwPm3cAq15tDnFk36H+mzByGdKQMueSxq0UKyiHYJTuwQJ
	658YidU3K1ZJIdRFoOhF/Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797452476; x=
	1797456076; bh=ydbj7z1LlbjFbLsU/W3q+ycHuul+WLe1Nzk8gpgzH7g=; b=u
	RDx3RBmsnrwG6wbTXX/yWocJ00jkK1N8r0TS20yKlaKV1wb+tqrwYOkenbotWaYe
	HtHPjLr9LZMxCwi1BcoBah1glxoQe5Zz8otbrutKz5Du55OLjUs/+2tW+iJHlUfY
	O2G9F/itGUm9biqS8+9UCvu/0ms2DjQj1cjh+NlL572eyXOCPkexS+jOSdFnmrHV
	CPDfYqqQFuMoNTMnJq2SazVCxuozuaZc/fFGSAAa6ZZ9B8wW9DHMOZpO16BKhvuj
	mhMvFcqDhBYkvYHhURXvkAQSfQimhr8Tqu1K0nfvU46t9/R95uWGJtk2thtaEzu+
	8KDJ4l+3hXWaL65bmpQjg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452476; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGtleXJpbmdzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:JtCz+QEfT+xWOaaCAmkQD70p+i64IVbqjw9X5dsAWXjZ1OF
	FhuLuvIT5n4hmNJkAKEY3bf+gLRBB5lfo3CvCWcgZMbLbjyWl2gNMr1G6945hXpE
	6kPu8fxIkncY3gDpbHMj9R4Tpq6oOTYoqsRokqZeRl+T1d0agv5QXyQFLgc8Mftv
	SCn17iyUuqyyF0ncEYFE9aaqpwtrXs0Y49KXvqGrOLtYlhv3AbHMViDb1IZAr86a
	5woR+B4N7pKcmScNptrKaLaBfrFa5t1QvO2o8czfXwbpQRlD/o1JNbu8irsrBVr0
	Vg4mAR6J2AtdczH0a7f4/eb+37g7y2NFV+zxDmA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:wAPHca399EzHfuEQ7e676HmqAcy3QJcsctwuUBCyan4=:VYhWmbd7NONVdJKdL16I2rxmN165zhX7pgydtRo2V6g=;
X-ME-Sender: <xms:vPIiaxuGoI89JG28j5piIEM6zPajh-k1KDASQLjKKr6h-g06v9ne2A>
    <xme:vPIia1QvSEZW7QhFQ-cySCYlg6USfjKKObfFzAjO4tw3TM3YeBmIBy7GZTafKh4Wf
    GHfcnaleWgsVGFhX7RaExQKQe9tfAHaa41m31wAgrdiVq8wjHO58qc>
X-ME-Proxy-Cause: dmFkZTER5a8lBj2LPZqsEzJaC2ErLDvv880BZ7sUETD8ynV/bNb6FMrVvlK3Jyaz6P31PB
    Ox1pT6JdQIAMmWkGcC2HZxw+OYnPiW6e+frjsSlRCoD59LJKvmjfUYAY3cVWCjm1ZapI8p
    /aaBYyI0wWYFkZ3uumonzI+H5FJCNaQUZTsfn29UQhmZOUQ+ayV4VFPEAZogY96XK8BnFp
    TxPVTAfEUq597V2dfp8XRE6wCd9G47K0QwNKggfFn4p2oyjUgpH4F2UaM9e0Yzs5GiTNkd
    hs/G7UN0cmNRARKE3lf01pl/g1/v3WI/Mj3yRqIySyiADuK3gsVF4UiZAhdRD5Ao/jUIFo
    4AZx01CAYp+qa/AlTknkxdG16MC78NpXjNoS7xeOziFsASPwhzr/zACrPL+Rm+xgqBHESL
    zltSiBqMEt/0pVtC+YwWVZ+hIJMwTMx+hYADGtBgUkLgeS3f8Q+tfVpu+6/pHsHDfukrd5
    6r3Paec/mrmbXcWtmZRSClOauthVjMNUO8FoP6YDkBA+VFjqTgbES6BYxQLVZHWaxYqnSw
    q5XhjKw0pdN2Dz4JBefP6j/YchxZibE94NqV8mXuxtIGcUg0qFLOBW6BlJgsR321ZncmGh
    KiEFM23dRBZEjcR3ff70eHQTDJ35Eyy3OeMGB8W7YDAWk116+IHpx0TbzvsQ
X-ME-Proxy: <xmx:vPIiaw4qCtTGpiNaqFT5qSPVsurNBU5yyxnBf4_04orffjBxGz8AGA>
    <xmx:vPIia9SaQ3EwPcjy5P6V1CCNbvSPaXneZ7wP6OBYiRniJAH-v1tjFQ>
    <xmx:vPIia41qBLcyjYcaVieDOHXbXBEO-CnORRyfYFHRxATF77LfXV4SWg>
    <xmx:vPIia85TA9iRMJO9xt7KEYX5FA77GZkLLqDGKBvDnyyTJqUMkMIqeg>
    <xmx:vPIia9D1BLjsc_qYx2csNG4P4KBwF_CaH08kJM31C_qxKVTc2lZxB-R0>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 7ABCEB6006F; Wed, 16 Dec 2026 15:21:16 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: Ag91wvT7BWfZ
Date: Wed, 16 Dec 2026 15:20:56 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Christian Brauner" <brauner@kernel.org>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>
Cc: "Jan Kara" <jack@suse.cz>, "Jeff Layton" <jlayton@kernel.org>,
 "Chuck Lever" <cel@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>,
 "Miklos Szeredi" <miklos@szeredi.hu>, "Aleksa Sarai" <aleksa@amutable.com>,
 "Alexander Mikhalitsyn" <alexander@mihalicyn.com>,
 "Jann Horn" <jannh@google.com>, "Kees Cook" <kees@kernel.org>,
 "Andy Lutomirski" <luto@kernel.org>,
 =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 "Colin Walters" <walters@verbum.org>, "Paul Moore" <paul@paul-moore.com>,
 "Serge Hallyn" <sergeh@kernel.org>, "David Howells" <dhowells@redhat.com>,
 "Jarkko Sakkinen" <jarkko@kernel.org>, "Jens Axboe" <axboe@kernel.dk>,
 "Eric Dumazet" <eric.dumazet@gmail.com>,
 "Kuniyuki Iwashima" <kuniyu@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 "Willem de Bruijn" <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>, "Jakub Kicinski" <kuba@kernel.org>,
 "Simon Horman" <horms@kernel.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby" <jirislaby@gmail.com>, linux-fsdevel@vger.kernel.org,
 linux-api@vger.kernel.org, linux-security-module@vger.kernel.org,
 keyrings@vger.kernel.org, netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261216-b4-ofd-seals-v2-11-96cfcda62dbf@bacik.io>
In-Reply-To: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
Subject: [PATCH RFC v2 11/15] fs: add F_OFD_SEAL_ALL
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

A container manager that passes files to something it doesn't trust wants
all the seals that the kernel has.  If it has to list them, it doesn't get
the ones that we add later until somebody updates it.

Add F_OFD_SEAL_ALL, which adds every seal that the kernel has for this kind
of file.  F_OFD_GET_SEALS returns those seals, but not F_OFD_SEAL_ALL.

The downside is that a later kernel can break something for a program that
uses this, if we add a seal for it.  If you don't want that, you can still
list the seals.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/ofd_seals.c             | 2 ++
 include/uapi/linux/fcntl.h | 1 +
 2 files changed, 3 insertions(+)

diff --git a/fs/ofd_seals.c b/fs/ofd_seals.c
index 0c6a730df6cc5..ec7a189327c98 100644
--- a/fs/ofd_seals.c
+++ b/fs/ofd_seals.c
@@ -60,6 +60,8 @@ int file_add_seals(struct file *file, unsigned int seals)
 {
 	unsigned int known = ofd_seals_known(file);
 
+	if (seals & F_OFD_SEAL_ALL)
+		seals = (seals & ~F_OFD_SEAL_ALL) | known;
 	if (seals & ~known)
 		return -EINVAL;
 
diff --git a/include/uapi/linux/fcntl.h b/include/uapi/linux/fcntl.h
index 3011054fa0564..d6e695f5219c9 100644
--- a/include/uapi/linux/fcntl.h
+++ b/include/uapi/linux/fcntl.h
@@ -98,6 +98,7 @@ struct delegation {
 #define F_OFD_ADD_SEALS		(F_LINUX_SPECIFIC_BASE + 17)
 #define F_OFD_GET_SEALS		(F_LINUX_SPECIFIC_BASE + 18)
 
+#define F_OFD_SEAL_ALL		0x0001	/* all seals that the kernel has */
 #define F_OFD_SEAL_REOPEN	0x0002	/* prevent opening the file again */
 #define F_OFD_SEAL_FLAGS	0x0004	/* prevent changes of the file flags */
 #define F_OFD_SEAL_META		0x0008	/* prevent changes of the inode */

