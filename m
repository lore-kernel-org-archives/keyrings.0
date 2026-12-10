Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937898;
	b=5Qq2dP2Jko+TVpNnVdC5FFdgC0FR/Zwptgq81oO+4Q7tJUhCtQwMPanKdysvfAbxfRG4
	 xCfq3zKqzvAlvE7v00kGw7G6okff+2OJ9rA1MlZTtm7kxGLVJzeD5EkPEYuTh8JLaHQWy
	 BqdymsJcD2xPxcxLngNBdWv6/PKCIAJmr/foKGLR771nRSIOUD58HWFrhaeSViH96cejS
	 Ay/76dw52wZ1dPS4Th1Y8nqN9vtAWAJOUA32pQB1sBwhSi5bIZZ9CkqjcrWXYJku1dGoh
	 6FA60j2UhEI1oCsEfqjadMaH2V0abe3U8GmEitbW7DejDY7zs4tr8wJNxmFolGbem1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937898;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Mime-Version:Content-Type:
	 Date:Message-Id:To:Subject:Cc:From:References:In-Reply-To:
	 X-Scanned-By;
	bh=aRcZlShfznihp6GOBoVRJZTeRYMwhgXf7U3g+NjOZ1k=;
	b=rSUYV2vs8C2QPD/OqURyFmoP+YxAjIFLLbT9X9VXcbQsrfzkuKb1xhxNCHvZn/ch9Tc5
	 YBZk+GROXEA2dBX3NDHFtziwS677+m+ileFpEz/1RARkt6UNFl5EVMxPTr4aMlxN0bgO7
	 S40E/X72MUHFl/gl1IdnlIvNPXwBB4LvAQwR2eBj06lf2ctSUL2xQjXBgY2GdA3/hDUgo
	 n6QoehB4XrsJnP57HAaSVG3j67ACJH4Q6sTpOWotIgdMhHb+SKe3u/QrwvpkdSDsb8V45
	 RO6eDqXZ3UcbeaKoAv9DzEavJe/FArLsuPqGEOlyc/6oUFxCAWOjmw7rTxCleXBorLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=H6lLp138;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD5B606A31D
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 21:24:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDD5B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=H6lLp138
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796937896;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=aRcZlShfznihp6GOBoVRJZTeRYMwhgXf7U3g+NjOZ1k=;
	b=H6lLp138LeCuTGMWPB7z8QQx7WL37Yb6zpCaLtaaXs0RnnCcsvUWnL96994FTt2eZawQe9
	g3+cfx9Q2g4xlZaZTQdakVPXlWciMHi5EUuRicTK/q2JjzI+yuH6dppvgD8XverFNW9xS+
	s2gk6s08p7yAzbJdafUjxYnUdIhNfyM=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-319-qrOoQtrvMqec8t8pd4mhOw-1; Thu,
 10 Dec 2026 21:24:52 +0000
X-MC-Unique: qrOoQtrvMqec8t8pd4mhOw-1
X-Mimecast-MFC-AGG-ID: qrOoQtrvMqec8t8pd4mhOw_1796937890
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 87CF51955F43;
	Thu, 10 Dec 2026 21:24:32 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 8A2051956086;
	Thu, 10 Dec 2026 21:24:31 +0000 (UTC)
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=9439807785f2b8d2279587c766aef7c7e04c6d102aea046d53a81f5cbe45;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Thu, 10 Dec 2026 18:24:30 -0300
Message-Id: <DNHDB9BSQNGQ.2TPTIIIWFRB31@redhat.com>
To: "Mimi Zohar" <zohar@linux.ibm.com>, <linux-integrity@vger.kernel.org>
Subject: Re: [PATCH 1/3] certs: blacklist: define skid: entries and add
 is_key_blacklisted()
Cc: "Jarkko Sakkinen" <jarkko@kernel.org>, "David Howells"
 <dhowells@redhat.com>, "Roberto Sassu" <roberto.sassu@huawei.com>,
 =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 <keyrings@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Eric Biggers"
 <ebiggers@kernel.org>
From: "Bruno Meneguele" <bmeneg@redhat.com>
References: <20261106173149.707244-1-zohar@linux.ibm.com>
 <20261106173149.707244-2-zohar@linux.ibm.com>
 <DN66LCLCYBP5.O2KSAOOS8SYO@redhat.com>
 <130326f3dc0cdccadb8577d411b0cd5645c70115.camel@linux.ibm.com>
 <DNB78EX2XOF9.1243PL8WAPS0R@redhat.com>
 <830b31b851e114fa5728c3b6549f461c3cce31ca.camel@linux.ibm.com>
In-Reply-To: <830b31b851e114fa5728c3b6549f461c3cce31ca.camel@linux.ibm.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

--9439807785f2b8d2279587c766aef7c7e04c6d102aea046d53a81f5cbe45
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8; format=Flowed

On Wed Dec 9, 2026 at 11:06 AM -03, Mimi Zohar wrote:
> On Thu, 2026-12-03 at 12:22 -0300, Bruno Meneguele wrote:
>> On Wed Dec 2, 2026 at 7:18 PM -03, Mimi Zohar wrote:
>> > On Fri, 2026-11-27 at 14:49 -0300, Bruno Meneguele wrote:
>> > > On Fri Nov 6, 2026 at 2:31 PM -03, Mimi Zohar wrote:
>> > > > A "tbs:" blacklist entry is only compared against certificates bei=
ng
>> > > > added to a keyring or presented in a signature chain, so it does n=
ot
>> > > > stop a key that is already loaded from being used as a trust ancho=
r.
>> > > >
>> > > > Define a new "skid:<hex>" blacklist entry, holding a Subject Key
>> > > > Identifier, and add is_key_blacklisted(), which looks up the SKID =
of an
>> > > > asymmetric key in the system blacklist.  Entries are added like "t=
bs:"
>> > > > and "bin:" entries and are subject to CONFIG_SYSTEM_BLACKLIST_AUTH=
_UPDATE.
>> > > >
>> > > > blacklist_vet_description() now uses a prefix table, since the pre=
fixes
>> > > > no longer all have the same length.  "tbs:" and "bin:" entries beh=
ave
>> > > > as before.
>> > > >
>> > > > For example, to add an entry for a certificate (the signed string =
must
>> > > > not include a trailing newline):
>> > > >
>> > > >   skid=3D$(openssl x509 -in cert.pem -noout -ext subjectKeyIdentif=
ier |
>> > > >          sed -n '2s/[ :]//gp' | tr A-F a-f)
>> > > >   printf 'skid:%s' "$skid" > skid.txt
>> > > >   openssl smime -sign -binary -noattr -in skid.txt -signer signer.=
crt \
>> > > >           -inkey signer.key -outform DER -out skid.p7s
>> > > >   keyctl padd blacklist "skid:$skid" %:.blacklist < skid.p7s
>> > > >
>> > > > The SKID is also the hex string in the description of the key on a
>> > > > keyring, and its last four bytes are the key ID in the security.im=
a
>> > > > xattr, so an entry is easy to correlate with the key it revokes:
>> > > >
>> > > >   # keyctl show %:.ima | grep 073d
>> > > >   927946571 --als--v  0  0   \_ asymmetric: test signing key: b780=
9c3372a07fe87248dcec7ff047a40fb3073d
>> > > >   # keyctl show %:.blacklist | grep skid
>> > > >   1014808518 ----s--v 0  0   \_ blacklist: skid:b7809c3372a07fe872=
48dcec7ff047a40fb3073d
>> > > >
>> > > > Signed-off-by: Mimi Zohar <zohar@linux.ibm.com>
>> > > > ---
>> > > > Changelog v1:
>> > > > - Addressed Sashiko issues: drop Kconfig change, linking issues wh=
en
>> > > > blacklist support configured, but without CONFIG_ASYMMETRIC_KEY_TY=
PE
>> > > > configured.
>> > > >
>> > > >  certs/blacklist.c             | 83 ++++++++++++++++++++++++------=
-----
>> > > >  include/keys/system_keyring.h | 12 +++++
>> > > >  2 files changed, 70 insertions(+), 25 deletions(-)
>> > > >
>> > > > diff --git a/certs/blacklist.c b/certs/blacklist.c
>> > > > index fa561c12eabf..9158bd9f9fc9 100644
>> > > > --- a/certs/blacklist.c
>> > > > +++ b/certs/blacklist.c
>> > > > @@ -32,6 +32,7 @@
>> > > >
>> > > >  static const char tbs_prefix[] =3D "tbs";
>> > > >  static const char bin_prefix[] =3D "bin";
>> > > > +static const char skid_prefix[] =3D "skid";
>> > > >
>> > > >  static struct key *blacklist_keyring;
>> > > >
>> > >
>> > > Hi Mimi,
>> > >
>> > > the script certs/check-blacklist-hashes.awk needs to be updated to a=
llow "skid:"
>> > > hash type too, otherwise build fails with "unknown prefix":
>> > >
>> > > $ echo '"skid:3afbecd5ee1d3d787c61270797e5c85065d030cc"' > certs/bla=
cklist.txt
>> > > $ scripts/config --set-str SYSTEM_BLACKLIST_HASH_LIST certs/blacklis=
t.txt
>> > > $ make certs/
>> > >   DESCEND objtool
>> > >   GEN     certs/blacklist_hash_list
>> > > Unknown prefix (item 1): skid:3afbecd5ee1d3d787c61270797e5c85065d030=
cc
>> > > make[3]: *** [certs/Makefile:21: certs/blacklist_hash_list] Error 1
>> > > make[2]: *** [scripts/Makefile.build:572: certs] Error 2
>> > > make[1]: *** [/home/brdeoliv/git/linux/Makefile:2244: .] Error 2
>> > > make: *** [Makefile:248: __sub-make] Error 2
>> > >
>> > > It seems to be just a single line of code and the file documentation=
:
>> > >
>> > > -       if (!match(part1[1], "^(tbs|bin):(.*)$", part2)) {
>> > > +       if (!match(part1[1], "^(tbs|bin|skid):(.*)$", part2)) {
>> > >
>> > > At the same time, I noticed you also dropped the Kconfig documentati=
on change
>> > > for CONFIG_SYSTEM_BLACKLIST_HASH_LIST when you fixed Sashiko's repor=
t.
>> >
>> > Based on Sashiko's comment, either drop the documentation change makin=
g the code
>> > self consistent or, as you suggested, update the script to fully suppo=
rt "skid:"
>> > rules like "tbs:" and "bin:".
>> >
>> > Either way is acceptable, at least to me.
>> >
>>
>> Ok, I see your point: SKID it not really a hash to be added through
>> BLACKLIST_HASH_LIST like full X.509 is also not supported here. So I'm f=
ine
>> ack'ing it as-is.
>>
>> However, to maintain the ability to add entries to blacklist at build ti=
me like
>> we have for binaries, TBS and X.509 (with CONFIG_SYSTEM_REVOCATION_KEYS)=
 it
>> would be good to have a config option for adding SKID in the same format=
 we have
>> for hash, not requiring the actual certificate in, e.g., the revocation =
keys PEM
>> file.
>
> Thanks for the review and Acked-by, Bruno. I'll keep this series focused =
on
> runtime "skid:" entries and leave build-time SKID configuration for a fut=
ure
> follow-up if needed.
>

Sure! And it makes sense.


--
Bruno Meneguele
PGP Key: http://bmeneg.com/pubkey.txt


--9439807785f2b8d2279587c766aef7c7e04c6d102aea046d53a81f5cbe45
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQFGBAABCgAwFiEEdWo6nTbnZdbDmXutYdRkFR+RokMFAmsbGI4SHGJtZW5lZ0By
ZWRoYXQuY29tAAoJEGHUZBUfkaJDwQUH/RumMjsyUcpmlf0g0rlaJux8HXDUS8Xc
6VJ3GsFFMTN+3QEm5hsTnToKYQybrAbO0e7ZUQdS12PxEq4xVnu7rVwULTfO+yBp
IZAvMnZE5pUIPXS+cKCdnj4UGITs+kA+RR3xr22dqA3NdUiCdAh9QGgQnFftPBNK
6PVk3uoUE8LwkDpkSYJfBcCDw0tby0g/vU8Y/NE1GiIvIEZlEpmEPFjY9KJvsS5L
OotxtNxkfrJ6YU7LKqAKsaykeeBHZEvDI2wO85Y4yvPoX0j4Qw8y2PmnSUfTdSXK
PA0w2yXLhjlWxO8VZOWl6G82+nafCxtmX0OR6uEioPUKmZwns4qj1BY=
=eujB
-----END PGP SIGNATURE-----

--9439807785f2b8d2279587c766aef7c7e04c6d102aea046d53a81f5cbe45--

