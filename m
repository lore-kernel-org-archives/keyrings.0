Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606993;
	b=wkxajrdnouLHgAVyWOigF1C43K1+g0ATMT1iHxTX2ei71meC2DY0H0kKgX84IX0m4SRr
	 ThpV4J+HF4OyzOdZuqo3KNvlvaBn/tqOxCnsNRJYJPnkNW6v/BPUa4yMT5fA94CoxWGKJ
	 5LtPabj1FHqwKY6ySTVV9UpDeQk7WlBLzlwsn1//3tIcuOCDFfs7x+iisXr6RhHYmyXVH
	 DqvtcE5b8eDYo7GDKX/MLxvLbfpA0whFr951v+vl7twO6AIvaI0ct5qovClfZ7LhjC/w6
	 an0p1WH/Nb98WLdryXVgX915ju5SHZj/JhK1yHCmngLQDFnpeJYFQxTgnQIu1XfwNOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606993;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=QcqHoLLz3m1JTsCyUbBPY6SW2LZQnQgXcKFBaI8UzSU=;
	b=siuD2R65DMMUHJMq6HWJsrc5/S9JAv7ql2VHUJFp4HtdcCJEMPhJ7hbea/Y6S3K5T7GP
	 xKpjcciSEFDxjmEQgI88N7W4LREM1/o/XwcxLAxqpfIcZFyPN2jnnSBFXibl5W6itwCHV
	 Issce/k0juc2Ly4IiU5wM7IZf2LnCIE/xWm/IamNLL5sGl2aZSPaPv7JBavwZ1MCtvI1J
	 bwIAU5h39BeoWCRFsQ6lrvvAlYXc5/00mnes5vDS8bZoIlldzCmCxg2fS6au75elgg6wp
	 2f11a7G+nCak72VMvAp9eTNzXiKJbMb4eRozeKYs5IgITAxMUyFJs3NtNXfnOOFiJiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=TV7pfgcj;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=P8jO6HGe;
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 959F3606A698
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 15:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 959F3606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=TV7pfgcj;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=P8jO6HGe
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 131911300896
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 10:16:31 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 18 Dec 2026 10:16:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797606986;
	 x=1797610586; bh=QcqHoLLz3m1JTsCyUbBPY6SW2LZQnQgXcKFBaI8UzSU=; b=
	TV7pfgcjVcoSBdPpfQgwxMYP6skvgLaTv9WWTkldGO8+c8vkUw41xqsJcatBF0c/
	Li//YZyiMQajcMluYbaS+3kAhvYeKOPeSc/wdBboWqD5sqphjvXJzdRBVuERj+pL
	OrQMSJlMQjfA4RW4cASmir+79sqDU34tGyGlLMCNpdQ7vSnu5PciO1izsIMwAw4d
	nLeW8mHWufbr+HY10JwUpYhLh0s3hczwkl/vVSiA535zicKJ9vfNo7X2Khr9CHSU
	6cz9FOh57jmlCMjnXvAyXdR5zb4QSkIhQzKazID0ZHEcX1i8QzmKQ4bhMRpUD2zs
	YCg2cTAnTcKpZ+7xdN8wUg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797606986; x=
	1797610586; bh=QcqHoLLz3m1JTsCyUbBPY6SW2LZQnQgXcKFBaI8UzSU=; b=P
	8jO6HGeGZIWjs86IZOAAZdK4JJsaBObf9H3JqvE6BciI0KDosGBUM+7q/LLpay7u
	aqR2Fm3Hy//242UyLUmVr8NE+qU/iFGfsoTlw7hmGI5hderY7PKuO2750MLDYWX1
	xYTw4p0bErQdPjiL7PpR7mKNslUV/NBZG373uVugMvCQ9RKJEM8T0tEFZEq7/oD1
	vO2wpgItpaWqURZWUrAZcto1/b3R7tT3TDDDQ34y72m9E+YBsGhYFxDM/XnY/96g
	B5t4twjdR60+JFtQ5pLVxmaPQ2TUsGJbggmhosA/TU1inf8WQ4mjJ+vAyazjPTNx
	L4TYUWNiuu4IbEpmvrJbg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797606986; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGtleXJpbmdzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:BmvSKEct6Vos3tf7T8svumvvT3S5ygyYoz2LwwYi8JEIcue
	BSBm6cVMp0P7kLDnoafInFO4zB+ZnH+0vfblRdFdcI8N/mq50pmYl4FyQPu8GGE7
	GI6ZhJR34qt23ebMQI8BzboyRt1JWsk3zgPKTrOGc/RP90xEfIIHMBe47bnhAl8z
	2gJId9JvAZj/eoRQkK0wXUZz3yvYz/lV50eGqn9MwrXFc/qaAXl4hIGhheGn/b6z
	OHMy4/B1LO0muS4ux3oBYsz6FACwhAuXIdPy5PMkTIkKE3BEfbF49Vm4wYDo2efa
	25wrdsOsnhWP5Mebex2IIpmcZ3Us2Wg8zsnnniw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:oKXgKww53cRZvz6of5tvI81DoPBoz3RN5dn4+27JRQs=:qDqHbYcZJJgzydsMYkuAtZ1iE+vvHbpQi0ip9WBfUG0=;
X-ME-Sender: <xms:SU4la7y02R4-yr25mwynfXqv_126MJDD9bWmnVRoYoLepVa2P1lAXw>
    <xme:SU4la-Gv8Ts-awYGL3TSmq4u_wGToHyQAgr1_Gd3EH6us3MF8qDH-FXMaAboN5Pzi
    fnpskgIdD0U_PiF7yk6ozqDLa8ssme4iDNkWcyaD-91xIGVGT7c3FH8xw>
X-ME-Proxy-Cause: dmFkZTFURXbDNyFytQH9O6i8HJ0yJbdaKbjjsKYm4x3fJiyhvjGQxBGvAB3zeUjlp75psp
    SnOcMyc4BuBgfXTV+101ZeJ61B5Suh3hiaGAV/GBwqayi2RYeY2LoHwWP6KK41KudcnQaH
    3DvIffebz74CtyY7KqZy/VCR9h6AK/Awkmx00o+FCSUyffct9o33kIkBQbamjXsJUxN1ax
    FgwM5vYYFwBidXz9vmJkZyAoBlwdCQGigUBIxgUUEjzusKjLVnrUivctWZ3gEqtAcPMYa7
    IACMohGvFxKQPAoCqh5nwwCCQOVVDTIqjrKFukc2trkK4prekqBhgn/lARz7lmaf5HJKVH
    mbBusFuGH3YtzvPLgOq054pVpiFVgTp0ef8utzJ3LvRmiRUDBGfjxb5pJfCD2jO7AvzUso
    3oM+q2z4JTNitT/rGFXiqpkdv60nZmWkZgBu9TE+Ox8/xF5XJB6r8r73yG+7p5yyBZH06t
    xcTgCiYK7KtYh0jyMU6XmuzI7pOPUa2lu3fsT9wCqSMUZdyeKhFKB4gEscGnkOT6RQdCoI
    /wQtJrmdDJ3uRiHYjiSODI2S1IA+2jj3jB4L5SlF0rT2Yu+zfTfiFZ8UmVNIMbcli5ZSsb
    oalp6ziltyJv1rZuhLukBicrzbqlTIlFl/5NT2yGTjZJQzrVl1pB0AFy7dcw
X-ME-Proxy: <xmx:Sk4la8JcDiM2sHhSNUKoaGJtzSoa1-Vzzwd3cWKO9xFx-O-_ZRq1MQ>
    <xmx:Sk4laycTtSa1yrl7HdjPOX5q2et0SIFPUKB-bEwuo_h4HmkvzwvWcw>
    <xmx:Sk4layunzpWEd_WYml9qNqLO5Ji41npOzt6b-jLKFxg1Vhu2zOI_XQ>
    <xmx:Sk4la2twzjdHA7nS453JPZbTVz__qrZdMLv6vhVGE8-8SVtc4ez19A>
    <xmx:Sk4lazEiOHUZre-0K1rRarAzMW4VEfSklQiUuVoBmkrsOI6Xn_H8bLSq>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id E5C37B6006E; Fri, 18 Dec 2026 10:16:25 -0500 (EST)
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
X-ThreadId: A_jicILu1-_c
Date: Fri, 18 Dec 2026 10:16:05 -0500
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
 linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org,
 linux-security-module@vger.kernel.org, keyrings@vger.kernel.org,
 netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261218-b4-ofd-seals-v3-11-93593b025d9b@bacik.io>
In-Reply-To: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
References: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
Subject: [PATCH RFC v3 11/15] net: add F_OFD_SEAL_SOCKOPT
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Every task that has a socket can change its options for all others.  For
example, it can bind it to a device, or attach a filter and lock it.

Add F_OFD_SEAL_SOCKOPT, which makes setsockopt() fail with EPERM.  Control
data and MSG_DONTROUTE are options for a single message, so sending those
fails as well, except for SCM_RIGHTS and SCM_CREDENTIALS.  So does changing
the owner of the socket, since routing rules can depend on it.

getsockopt() still works, except for SCTP, which can also connect sockets
with it.  SO_DEVMEM_DONTNEED works too, because it only gives back memory.
The sockets that accept() returns don't get the seal, since whoever accepts
a connection also sets it up.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 include/linux/ofd_seals.h  |  3 ++-
 include/uapi/linux/fcntl.h |  1 +
 net/socket.c               | 53 +++++++++++++++++++++++++++++++++++---
 3 files changed, 53 insertions(+), 4 deletions(-)

diff --git a/include/linux/ofd_seals.h b/include/linux/ofd_seals.h
index 4cfb1b220aaa6..1cb719ee8fcb0 100644
--- a/include/linux/ofd_seals.h
+++ b/include/linux/ofd_seals.h
@@ -15,7 +15,8 @@
 				 F_OFD_SEAL_IOCTL | F_OFD_SEAL_META)
 #define OFD_SEALS_DIR		(F_OFD_SEAL_FLAGS | F_OFD_SEAL_IOCTL | \
 				 F_OFD_SEAL_BENEATH)
-#define OFD_SEALS_SOCK		(OFD_SEALS_FILE | F_OFD_SEAL_ADDR)
+#define OFD_SEALS_SOCK		(OFD_SEALS_FILE | F_OFD_SEAL_ADDR | \
+				 F_OFD_SEAL_SOCKOPT)
 
 /**
  * file_sealed - check if an open file has a seal
diff --git a/include/uapi/linux/fcntl.h b/include/uapi/linux/fcntl.h
index 2f68942bfc8f0..2d3f7022c1777 100644
--- a/include/uapi/linux/fcntl.h
+++ b/include/uapi/linux/fcntl.h
@@ -104,6 +104,7 @@ struct delegation {
 #define F_OFD_SEAL_IOCTL	0x0008	/* prevent most ioctls */
 #define F_OFD_SEAL_BENEATH	0x0010	/* prevent leaving the directory */
 #define F_OFD_SEAL_ADDR		0x0020	/* prevent bind() and connect() */
+#define F_OFD_SEAL_SOCKOPT	0x0040	/* prevent setsockopt() */
 
 /*
  * Types of directory notifications that may be requested.
diff --git a/net/socket.c b/net/socket.c
index ce15f75497498..0799b50288368 100644
--- a/net/socket.c
+++ b/net/socket.c
@@ -682,11 +682,19 @@ static bool sock_sealed(const struct socket *sock, unsigned int seals)
 static int sockfs_setattr(const struct mnt_idmap *idmap,
 			  struct dentry *dentry, struct iattr *iattr)
 {
-	int err = simple_setattr(&nop_mnt_idmap, dentry, iattr);
+	struct socket *sock = SOCKET_I(d_inode(dentry));
+	int err;
 
-	if (!err && (iattr->ia_valid & ATTR_UID)) {
-		struct socket *sock = SOCKET_I(d_inode(dentry));
+	/*
+	 * sk_uid is as good as SO_MARK for routing rules.  The inode lock keeps
+	 * __sock_release() from clearing sock->sk and then sock->file.
+	 */
+	if ((iattr->ia_valid & ATTR_UID) && sock->sk &&
+	    sock_sealed(sock, F_OFD_SEAL_SOCKOPT))
+		return -EPERM;
 
+	err = simple_setattr(&nop_mnt_idmap, dentry, iattr);
+	if (!err && (iattr->ia_valid & ATTR_UID)) {
 		if (sock->sk) {
 			/* Paired with READ_ONCE() in sk_uid() */
 			WRITE_ONCE(sock->sk->sk_uid, iattr->ia_uid);
@@ -827,6 +835,11 @@ static int __sock_sendmsg(struct socket *sock, struct msghdr *msg)
 	    sock_sealed(sock, F_OFD_SEAL_ADDR))
 		return -EPERM;
 
+	/* MSG_DONTROUTE is SO_DONTROUTE for one message. */
+	if ((msg->msg_flags & MSG_DONTROUTE) &&
+	    sock_sealed(sock, F_OFD_SEAL_SOCKOPT))
+		return -EPERM;
+
 	err = security_socket_sendmsg(sock, msg, msg_data_left(msg));
 
 	return err ?: sock_sendmsg_nosec(sock, msg);
@@ -2406,6 +2419,11 @@ int do_sock_setsockopt(struct socket *sock, bool compat, int level,
 	if (optlen < 0)
 		return -EINVAL;
 
+	/* SO_DEVMEM_DONTNEED only returns what a receive took. */
+	if (sock_sealed(sock, F_OFD_SEAL_SOCKOPT) &&
+	    !(level == SOL_SOCKET && optname == SO_DEVMEM_DONTNEED))
+		return -EPERM;
+
 	err = security_socket_setsockopt(sock, level, optname);
 	if (err)
 		goto out_put;
@@ -2507,6 +2525,10 @@ int do_sock_getsockopt(struct socket *sock, bool compat, int level,
 	sockopt_t opt;
 	int err;
 
+	/* SCTP can also connect a socket with this, so don't allow any of it. */
+	if (level == SOL_SCTP && sock_sealed(sock, F_OFD_SEAL_SOCKOPT))
+		return -EPERM;
+
 	err = security_socket_getsockopt(sock, level, optname);
 	if (err)
 		return err;
@@ -2693,6 +2715,26 @@ static int copy_msghdr_from_user(struct msghdr *kmsg,
 	return err < 0 ? err : 0;
 }
 
+/*
+ * Control data is mostly options for one message, so F_OFD_SEAL_SOCKOPT only
+ * allows what is passed on to the peer.
+ */
+static int sock_sealed_cmsg(struct msghdr *msg)
+{
+	struct cmsghdr *cmsg;
+
+	for_each_cmsghdr(cmsg, msg) {
+		if (!CMSG_OK(msg, cmsg))
+			return -EINVAL;
+		if (cmsg->cmsg_level == SOL_SOCKET &&
+		    (cmsg->cmsg_type == SCM_RIGHTS ||
+		     cmsg->cmsg_type == SCM_CREDENTIALS))
+			continue;
+		return -EPERM;
+	}
+	return 0;
+}
+
 static int ____sys_sendmsg(struct socket *sock, struct msghdr *msg_sys,
 			   unsigned int flags, struct used_address *used_address,
 			   unsigned int allowed_msghdr_flags)
@@ -2732,6 +2774,11 @@ static int ____sys_sendmsg(struct socket *sock, struct msghdr *msg_sys,
 		msg_sys->msg_control = ctl_buf;
 		msg_sys->msg_control_is_user = false;
 	}
+	if (ctl_len && sock_sealed(sock, F_OFD_SEAL_SOCKOPT)) {
+		err = sock_sealed_cmsg(msg_sys);
+		if (err)
+			goto out_freectl;
+	}
 	flags &= ~MSG_INTERNAL_SENDMSG_FLAGS;
 	msg_sys->msg_flags = flags;
 

