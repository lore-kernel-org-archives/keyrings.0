Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796067097;
	b=ID9pfrmeefLzi+WgBXvGk5nffumMEoVT+kJgctjETxg53ocTdmmibF3zQfj7TsZA5FCc
	 A2P6W6p2ZUWLlcmH2U8O0MgL5/eg0lrL0aNIRMJ+tlR8K34HMPW8kod4yycs1enmRY8I2
	 2ssuze0qWJSGQim5PGatSDrKXfQ/Oiecwe5M02zdOEGbNVItRvcI0yY0F7Pa1PAHOSz79
	 wTueLNMOtm0XNd9uKgUeOuC1BcaQwqHb58Gc7wFdSjCraFyA8O1jvswoAKCsA5H8rJm/k
	 /BgHw8tL3pAQS8r1OsdGmjLhFGcdE8ttOOx4SCFGomq2UwNy1TlT/4KOTOMJKpXn3Pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
	b=AddDqn71U8pQ+6AVyaqw89rIK1FZtec5DzMncAsV+Z7hIcmmOLat9Tg53ZXprVubrV2s
	 BqdBhdt3BiAeeDewF9gIL1eL8NnD4DDk6raUSfSy1lZrA3BpH/WhQabHFzwEfmqvTf9QZ
	 IhwjGL8XCiSDty9QhSWGyh/n1cFj9J5V4bU+qv+u4R606PDbDWPR/kwm6V8eyl6ePfwX/
	 V0+I6rwt9HHB45h5GJZbpl2Kkd9k5XflCjEnKWmvrztcnO/wATAtzB9m9lVNPrs4EsbQv
	 DAM5BqP6wz3jKx4fy/KGl4QpRbV3k/WnoPWe8a5XRqTWJBod+ouGdxIBxEItiKHECzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PEuEelGy;
	arc=fail smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7771B606A32D
	for <keyrings@vger.kernel.org>; Mon, 30 Nov 2026 19:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7771B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PEuEelGy
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-677bc4704cbso12708637d50.0
        for <keyrings@vger.kernel.org>; Mon, 30 Nov 2026 11:31:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796067096; cv=none;
        d=google.com; s=arc-20260327;
        b=lBD3g3WFlosenTEXhojm7dpW0CPV2MCJwjAYEheJVNeChMMllIpfi9dbtJDj61EOVP
         6Fdy/iH0q+2wyU49VBS+kCupnMkr3N1rq/2NjfZiLBBqcmCz/hKRmuvdJkYi+Coe/zNQ
         dvFMh3KxvB5vD1Jg9eoOxlhNHrAQ+BlLlrWzZ20oub6O7QsSHzN3ld0qmbVWQIJYouFY
         9gLnfnhen0xB3WrqTsIupQrwixRQPeJQIyGSRET88oEBpxcEncOVD3JlQhtDeZK/Lzmw
         thwk+TNWfLfJKpKkh+MZWSCOUWTHK7j/MndJaRmaYPSROUsEyFWs6TNZfl/2zZ5dEDDu
         7ErA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
        fh=JnpKlje3TSNTTvmxP4ZldbA5CuWkQMnMmSjmCkLHEi8=;
        b=dBuK4nZELHW/JoaUyd89w3FZDRG4kfOHjKOKFk5nHfgYzTi7aKHOq2uO3RNKSHXfsV
         e/c7m47yhBzC7FpE+BNospmb9ycLr63m/qcON+umiNdjn5Rta23w4NvB5FD6UemUS/so
         BX9QnX+44iqLahkTcYpubNOlcUFjDSnEWvGV2ecdaTOlr/VA5iuIfpAfg2FnwPzAJ8PO
         cBZtJTuuk77O/36DN3s/7s1a6oO1IFUwYB6GNhMf+CQNVP98QR3tcetZczyaptovs7cf
         dyorbj/IxZh0gcgkDzcdtqvQyWoX8CtlTbiRNz5hG03YLkiInnIIrGPtdFzZmiTqjPMf
         LDUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796067096; x=1796671896; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
        b=PEuEelGyXhdRAar8PDfzmPiPpttUiLyIHdESDupTaUaL5FSCegYgYm2BXuecJnMctm
         19aIV3rP4VzftmgFgClKDsH4WZUzlmNdQgdj4xR8ehwuNNAhdIoEBES162etW3e8+N8f
         X75z/JYcBT6QlRW+LcSjPkKatHc+u8TYj7dqjZ9A/1llGxLN/9jzDbxb2ttnvIpDQxc3
         DyAnJKlxFjB4tk+NtX+j8ayDn+nSSjLA1SDTRfcUA0Pqz8NdjKrvBxKeCtsp4S0YXcKF
         D4q3rkRrj8mLH2ph3PSjS++d0ANH8jzgBRxF5+Tj5uNGlMZUiXOBHxHxRI7yR9MfunPG
         KRMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067096; x=1796671896;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
        b=OtPlsaAS+JxhIX9KGhVDTxNVX3rO6u5iF8oIE9eU/r6uAoZQ6kBb4Z+Vuu0puzsSbX
         yp8Hn+QZk1CQDBRQnxLqKxHxslE1gXo3NQ0pQ+/JIrNQ9hMk8lsqT5gFDN/TASPgMsaF
         e0KvCLVniI2l66J0AcSEUcvnD524wI8GTfy3pzdaiwFwcelPucAkwvrcgq+LU7gChyJA
         nVgYA6LtZYrR0r3d70tAUvrIfwgWNflKwlflwAVvm1A8y8uGku+j7MOddX2L2QsmcYqW
         TgV7+DeFbT3aazDq4YdkrAWf8e1Iy44ajVmu/gdaF8KJD+TdJhSrs1ewYUuTiwqAF2CS
         bWRw==
X-Forwarded-Encrypted: i=1; AL+hErGLTmb4tR5j1HqDGGY24FKYoorRff3OSZO/i9g9m1T9zToU32M5ocWKz1sGpx2IIOoIVV5Vc4K7wQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8W1UkkhnEDSfPgdoYuFtzvQFKIFsDJikni+i5Nw8HDTHu/Kd02
	Qta24rmNTO278f8icB48KutiOSw8NbNQoFgyV1BIuvfpKfa9Be2eka37kGJNdR+ZnRExWdui0V/
	SzSsxhFB4b0b8ostYtUaXasTBVAMtHnSlFOZSpqQD
X-Gm-Gg: AZFdTZdGX9vGRRNI7txKxWXvI7VqFroYmbyRZgr4lp2KAHEZZjFOliiAXV59j6riuXA
	yI7mdcob1hPdK8vUcS3FgWqP8CC3sBB4968vlUliptRhCZmypvlnyXn0p4hpJdO9dRhpvRKUZnN
	gStTOqSfZZuRErfDEoJ4ZVOt9dU3GhWRs8TCP9ZJkjawRvcA3I0jtkzGmcJyp0W+h6ZZC5Lnel/
	ryggkjyeaIt1qCzjFcvk3STkURRHbshLq6Z8tOz2+qOWmru3LpYJa9UOjf1E3caebLJZP43bA0i
	dCMIIECEw4rfaQrdp1Q6/qMnMKxTIf/RDnYflZM9JuQPSxpiFGbn65+zutpr9g74IGW0FRh5xKS
	6BWQ0zqXpU+bMhrt/TEQgPRPRtJkF3FnxGNY0
X-Received: by 2002:a05:690e:1444:b0:67d:b8a9:2575 with SMTP id
 956f58d0204a3-67df43f279cmr12117246d50.30.1796067096469; Mon, 30 Nov 2026
 11:31:36 -0800 (PST)
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Andy Lutomirski <luto@amacapital.net>
Date: Mon, 30 Nov 2026 11:31:23 -0800
X-Gm-Features: Aa3M54rj6RGojO49SgiXSP_2-zkb2g5ubFsZHJUbtaW9Pa2HF2zEsbJU30zucG0
Message-ID: <CALCETrVHsA8uW3sPiR2x6oucq-be9eqB_QZSvK3=s8qUF2MiLg@mail.gmail.com>
Subject: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Christian Brauner <brauner@kernel.org>, selinux@vger.kernel.org, apparmor@lists.ubuntu.com
Cc: Andy Lutomirski <luto@kernel.org>, "Hallgrimur H. Gunnarsson" <halg@google.com>, Serge Hallyn <sergeh@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, 
	"open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:39=E2=80=AFAM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> But I really really want to merge CLONE_NO_NNP. But please call it
> CLONE_CLEAR_NNP from the other thread. I merged CLONE_NNP for v7.1 and
> it sets no_new_privs on the child, so CLONE_NO_NNP right next to it is
> going to be confusing.

I agree on the name.

I looked at the code.  I think that the core functionality would be
quite straightforward (like ten minutes total writing the patch and
some more to test it a bit).  But there are two messes:

- apparmor has this thing:

commit 9fcf78cca198600b27c44b4e50f00f8af3927f17
Author: John Johansen <john.johansen@canonical.com>
Date:   Sun Oct 8 18:26:19 2017 -0700

    apparmor: update domain transitions that are subsets of confinement at =
nnp

    Domain transition so far have been largely blocked by no new privs,
    unless the transition has been provably a subset of the previous
    confinement. There was a couple problems with the previous
    implementations,

I'm concerned that the whole mechanism is unsound with CLONE_CLEAR_NNP:

1. ctx->nnp is a single label, but in a CLONE_CLEAR_NNP world it's
possible for a task to set nnp more than once and to have labels that
are not logically subsets of each other at the times of both
enablements.

2. As noted by the comments in the code, it fails to actually capture
the enablement of nnp -- it captures the first exec after enabling
nnp.  But one could set nnp, then set a malicious seccomp policy, then
CLONE_CLEAR_NNP, and then exec and change labels, thus compromising
the new label (but only scoped to a new userns).

I'm honestly not convinced that #1 is an actual problem.  #2 is,
although it's arguably a fixable bug in the code.

One solution to both would be to disallow CLONE_CLEAR_NNP by an
apparmor-confined task.  Maybe this is a good enough solution to make
CLONE_CLEAR_NNP useful.


selinux: The logic seems to all be in check_nnp_nosuid and its call
sites in selinux_bprm_creds_for_exec.  This has a similar issue to
apparmor's but without the exec complication.  A malicious confined
task can set nnp, set a malicious seccomp policy, unshare and clear
nnp, and then compromise a label where the policy did not intend to
grant permission to transition to that label under nnp conditions.


The problem is that my proposed apparmor solution doesn't apply
cleanly to selinux, as there is no kernel-level concept of an
"unconfined" domain as far as I know.  There is a "permissive" domain,
but I don't think existing policies use it for the unconfined domain.


Anyway, here's a concrete proposal:

We add a new LSM hook clear_nnp.  The logic that one may only use it
when unsharing userns goes outside LSM (because there is nothing in
the hook that indicates that userns is being unshared, so it can't go
in commoncap).  Apparmor implements it by only allowing unconfined
tasks to do it (and apparmor devs are welcome to change this policy if
it becomes useful).  selinux adds an actual new policy
PROCESS2__CLEAR_NNP.

Open question for selinux experts: does this need a policycap at all
or is the handle_unknown mechanism adequate? Should the existing
selinux_policycap_nnp_nosuid_transition be checked?

--Andy
