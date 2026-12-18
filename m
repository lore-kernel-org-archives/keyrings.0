Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606769;
	b=2VmUdgrlsC2eL8sTm/KXyPkKQ8aEOkaL2aYtWkoXO7mzURaH2PiJeHZWSVAD96LjfIBE
	 B51Ia9u6A9CC35kE2uILnuZVGS1rarnSXHdOLKir6VWsxrJrwrhFiohxwU7Cc//VeZisR
	 g5ZI7IG2n8+klxU2wK1GrNFMZR5PYsevrkdqMT554kQ0eIWYpgZZTGTRBqel6iqq0hWx0
	 go76L6YCXS3nZhI3aZoWaI9rGhK2xwA+VXF2PTh2G3cS9Ec+ccha4zqtiD2xVP8cuuIoT
	 VePb/ICcwZrt91i3D9jywtR4ZA846GyVo4Qiz3eeYX2v5e+yUlSNhCncZijimvULRCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606769;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=xRv0Zo7bdOt998rVv2pnfi7ME2qkrNjXosjKxBrAJjA=;
	b=4SAwnJvIxxJDijNhCXs1es+Wk0JPirkrJJMfu881XdEqlC77AY/yP8fRynIrjrlWZ3oR
	 wIusLC7A/728yvhVLadbPFooOmHpLAHHU0FsZ30NAdcgkx/yuusGe0QAyr40YLnmFInrt
	 XZH4wn+JwTyJ7w3DjZibj9tThptEBMi4j+53KD9kXqP90ZbLrV7rBqhAphCfwUT/b38nL
	 uwEfRdsnYVcA0Zmou0F+7UOcZAb/+1ehDy1orlkgD7INJCT2WF21sRqoxWVVaZqej8h5T
	 Oa3E7TLS6bJAOJublSzBAp9BPLs3epQNWWu/u29HkDQaPqIMOyD5eZhZJAH4uuEGvyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=Q7C4ozVV;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HEtBU393;
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C3760A2600
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 15:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C3760A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=Q7C4ozVV;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HEtBU393
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id E9CCC13008D4
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 10:12:21 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 18 Dec 2026 10:12:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797606737;
	 x=1797610337; bh=xRv0Zo7bdOt998rVv2pnfi7ME2qkrNjXosjKxBrAJjA=; b=
	Q7C4ozVVlSrj7CejbZTUlDOtzvV72SNNbnR/XOrQH1sHSMEL24DcrnUAm4JL85kh
	RNOOoE34UVgxFlIbINEYs2TfL7qUCrmt/+K+vq695WKpUQlofxUWOm85KyPS4Sch
	vCHLA4VLTFIIxho5gUOb8089FujW7EPlp3tQ+0B84KBiqb/3Scb8J79ASXgHJA5s
	YrsNh+5gCZG6u2yfhRU96vhC9Rarcmdea6gkTRGOj1wCCZoLRiUDuMmTvPVtVZVJ
	FwBAJhNHp0R2rSgZOqEKh7HMjb5HwoYr6nTf5RFIiWyE6jcZU8+lIIxNbJhtQxbH
	ksd61i8SzB+zXfn4ANW8Xg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797606737; x=
	1797610337; bh=xRv0Zo7bdOt998rVv2pnfi7ME2qkrNjXosjKxBrAJjA=; b=H
	EtBU393vihwWOdm95rkgk0r4Usyy856hXDOKAAgOUfokboFT69uVAhRucRixftQS
	fURfJ4+9Ijpywnr/ZrQmGhFSCKy4uS/6mUZnFB7gZN0D6WwlfNOVxlBHHrOen/Wr
	zdibwv/SSnPntyrVCB/tMAvXGU0epAoYOFHTpwoy6khxg8+Yyp67Dc6aB7Z/3WbF
	BnP15/e5XQuFiBH10pwS1Hwmju33pgCv8UnNIZwJV58Aw6Y8nqny7/yesCXbYl6s
	9mRl+RoK4+KGbZ38DPjxoO4oFmdU3YxyXET0A95pi596L13sUgDfeS5E715CLwRv
	r9ePnwWQOunOdv56gowDA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797606737; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGtleXJpbmdzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:kymff8YSSGKomO6WW/IsOVv7BSJYC0AWtQPA/yN1ACa6HXH
	Z92UCqVDSss6iChaiPLhXGataXqLzzaNq40YmdyDQUWQ3HDIKNI9702ZUCQj+xeu
	m8wPiWhhFOc5zZpqNHBv4ibfk6OpGsNgEoN+NKP7l2D4NSk59/Fvd5S6LBkTDy6H
	qSVgVungLRL6RSS5V7LOGBbQo7HwQGPyZSQil8BklWldY07Yrg78t8cvWa/X1Etx
	y08qXPbs+vwl5M0xYej5S53JY1OAtb5B656x9uxfXQMHl5nxihpUQrFMBqpJ+QUy
	oreeLQkuLu3cZBEXpmiyulIIWtVlHno0mzRE8pA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:m75r+PZ/ShRCDAwvfeSJ0jc/Vk30mBgT57t7Ht0LsA8=:e64BOsqsQxO+haZ9PXgfHGhCrDOXXdCm4vkEoPnMrcw=;
X-ME-Sender: <xms:UU0la78iq37nweK-r24r-q3tXwGD3wM1ehsv8KG4bdNlrKoNoWB7Kw>
    <xme:UU0layg5uDX3NEhrELGuf-53zWsLwalgdCdiQn2uIQ-PbIN_7rF8bP7ENxQU6HboD
    x32zvVRDoEqsIi0cMLuj3bqengpG0eI2W_xBUhBJnU-N680vSVSJJfM>
X-ME-Proxy-Cause: dmFkZTFBk78j23J+WFPpF5OHVMx6y3Xl63pFl7iLhsRnw3rW7zyz2TLupSICDHa1mcncvr
    hqGNx/fBaF+8BPLmZwrSTA91YfkWn7q14nTbBCmBB+jMccuyW4Kw9S7UJd0JgTwvknvG4l
    QP2S+Of7rkFyloxeZ7CthFwOj3wwV9fA3Qv8+iMhopDmVbuu/qBAz/joJseLh33Dvz3fF3
    iodLOjgi1DNaMsIpG/qeBW54iRz/r00b8WmDq9972F/Ncjyk+FwzqWvmoz/PAn7Ezx+urX
    BbQ748FT1rtdhy0El4UwuqDXWvtDS5Ou16Fvt5PxjCo5gGTGE17XBtoNTY/eZISDLAssZD
    achTzLPJMmiHLJNQx79AhOqZYHtWMYU44+OslNbFMkWAc1zSegTsiAqJh7MGEFzri4H9om
    qdqiH6fyhln9QeNYmhiYz+XEb10YaG/vn4eWN400scTMvKG6HPo01rOAMj1zYBzzEgc175
    Lmkmgqyns5mLCIm6KDJid5UruwqSb/cIEl8AP/6Qj6fTFvQkdb+9BviY2ga0ziWE7VjlNK
    RSR4tOxCqGMrGenHLlWG5d0O6lv3QhG61SlzvKqsG7PJ5KtKkofNLgWZzl6RgDiKPwSZDF
    FXLf142/j4cawW+ybp26DAjrau6F6pcIUM/J16lcMu/tzQBDXu1RRVK12MnQ
X-ME-Proxy: <xmx:UU0lay1N0QKDhRRnm9-3NmCJTvsUIHzYthmpoPTq5-s-QTVs589O8w>
    <xmx:UU0la7aSWf2WI8zr8UmUBottkGtvjBbkni6o8Rp9ndmOmBoLgXjiEw>
    <xmx:UU0law5xR154IulJ8S19Ls8ONpaYxz-nVYe6f4XIf-QdUX_9oDqoLA>
    <xmx:UU0laxJY4g91GD0tcZzvgIYiYXU6iN0x9BJMBQzFKpAPaHki8asQEQ>
    <xmx:UU0la67LRCBnMv-JDhjXnl7a6Y45vS5Mj7Wp2S-1gFth4Wk4zt69ySpX>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 10930B6006E; Fri, 18 Dec 2026 10:12:17 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
From: Josef Bacik <josef@bacik.io>
To: Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Jan Kara <jack@suse.cz>, Jeff Layton <jlayton@kernel.org>,
 Chuck Lever <cel@kernel.org>, Amir Goldstein <amir73il@gmail.com>,
 Miklos Szeredi <miklos@szeredi.hu>, Aleksa Sarai <aleksa@amutable.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>, Jann Horn <jannh@google.com>,
 Kees Cook <kees@kernel.org>, Andy Lutomirski <luto@kernel.org>,
 =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 =?utf-8?q?G=C3=BCnther?= Noack <gnoack@google.com>,
 Colin Walters <walters@verbum.org>, Paul Moore <paul@paul-moore.com>,
 Serge Hallyn <sergeh@kernel.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Eric Dumazet <eric.dumazet@gmail.com>, Kuniyuki Iwashima <kuniyu@google.com>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Simon Horman <horms@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org,
 linux-security-module@vger.kernel.org, keyrings@vger.kernel.org,
 netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH RFC v3 01/15] cred: add a cookie for the process
Date: Fri, 18 Dec 2026 15:09:37 +0000
Message-ID: <20261218-b4-ofd-seals-v3-1-93593b025d9b@bacik.io>
In-Reply-To: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
References: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

F_OFD_ADD_SEALS needs to know if it was the current program that opened a
file.  f_cred has the credentials that it was opened with, but they don't
say which process they're from.

struct cred already has the keyring of the process, so add a cookie to it
too.  fork() and execve() set a new one, just like they drop that keyring,
because the child and the new program didn't open the files that they
inherit.  Threads, setuid() and so on keep it, because that's still the
same program.  So open() doesn't have to do anything, and struct file
doesn't have to grow for this.

struct cred grows from 184 to 192 bytes, but that's what the slab already
uses for each of them.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 include/linux/cred.h         |  1 +
 kernel/cred.c                | 15 +++++++++++++++
 security/keys/process_keys.c |  1 +
 3 files changed, 17 insertions(+)

diff --git a/include/linux/cred.h b/include/linux/cred.h
index 7fb1663a5fc68..1681c264453f7 100644
--- a/include/linux/cred.h
+++ b/include/linux/cred.h
@@ -143,6 +143,7 @@ struct cred {
 	struct user_namespace *user_ns; /* user_ns the caps and keyrings are relative to. */
 	struct ucounts *ucounts;
 	struct group_info *group_info;	/* supplementary groups for euid/fsgid */
+	u64		process_cookie;	/* which program it's for, never reused */
 	/* RCU deletion */
 	union {
 		int non_rcu;			/* Can we skip RCU deletion? */
diff --git a/kernel/cred.c b/kernel/cred.c
index 5e10e0bdd11e9..98a27ef036e28 100644
--- a/kernel/cred.c
+++ b/kernel/cred.c
@@ -8,6 +8,7 @@
 #define pr_fmt(fmt) "CRED: " fmt
 
 #include <linux/export.h>
+#include <linux/cookie.h>
 #include <linux/cred.h>
 #include <linux/slab.h>
 #include <linux/sched.h>
@@ -224,6 +225,15 @@ struct cred *prepare_creds(void)
 }
 EXPORT_SYMBOL(prepare_creds);
 
+DEFINE_COOKIE(process_cookie);
+
+/* For a new process, or a new program in one. */
+static void set_process_cookie(struct cred *new)
+{
+	guard(preempt)();
+	new->process_cookie = gen_cookie_next(&process_cookie);
+}
+
 /*
  * Prepare credentials for current to perform an execve()
  * - The caller must hold ->cred_guard_mutex
@@ -246,6 +256,8 @@ struct cred *prepare_exec_creds(void)
 	new->process_keyring = NULL;
 #endif
 
+	set_process_cookie(new);
+
 	new->suid = new->fsuid = new->euid;
 	new->sgid = new->fsgid = new->egid;
 
@@ -316,6 +328,9 @@ int copy_creds(struct task_struct *p, u64 clone_flags)
 	}
 #endif
 
+	if (!(clone_flags & CLONE_THREAD))
+		set_process_cookie(new);
+
 	p->cred = p->real_cred = get_cred(new);
 	inc_rlimit_ucounts(task_ucounts(p), UCOUNT_RLIMIT_NPROC, 1);
 	get_cred_namespaces(p);
diff --git a/security/keys/process_keys.c b/security/keys/process_keys.c
index c878a5f8d47ca..f4652c6bc8dcf 100644
--- a/security/keys/process_keys.c
+++ b/security/keys/process_keys.c
@@ -999,6 +999,7 @@ void key_change_session_keyring(struct callback_head *twork)
 	new->ucounts	= old->ucounts;
 	new->user_ns	= get_user_ns(old->user_ns);
 	new->group_info	= get_group_info(old->group_info);
+	new->process_cookie	= old->process_cookie;
 
 	new->securebits	= old->securebits;
 	new->cap_inheritable	= old->cap_inheritable;

