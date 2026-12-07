Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681497;
	b=s9o9gTRD8mDIluEsy23ROz4ZIUgeXsyznoqorSKZvBdOpqeVrlsTwi30k5qRaha8ekRb
	 kTGXlWkpGoJ7DEC3Ek5KXlQoCDc3OApwp00XSSMoNEj9EWwN6PkfPAhokfC9ibFjBMars
	 rhPJiJa2mX6B3lbX/UP5eTe2zt1LJutClfjYO7ZbdMymJgCAYW7MT+WrOM+STVEuFKR8S
	 +/oxSLzymrxc8+OwnTdHisY0dOaYfuvL0np7Nvv8d9AGl+Uh2Q2AF8gJEYnZyUJkY/Sdt
	 zs3zS3TnI6SF0bK7o8PYIjs7ms4JWDytkm1krIG+2FX9d3A/ZVmFDXpCLACpDIn4+0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681497;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Mime-Version:Content-Type:
	 Date:Message-Id:Subject:Cc:From:To:References:In-Reply-To:
	 X-Scanned-By;
	bh=9R/s+sZlZH7IS4uCbIdxxqlITCeDDCtFBRB57O5XLjY=;
	b=AxXBQkewz+oZOQOgyD+3NjX1ZbTRJN5i0o8BcvznKDs/OZzfV37ESS1M2mdQT/+IVCOa
	 N+HGVosyuUBZ7GnokKRO312h6fuQqSZUyT/ul8a8Sl+HWoe+0Jjm5NP1KqbVkfw/h4j3G
	 fovcdOQycUhBU75WNJ0byeN+oEfz3eQeF5TFVG6o0HgP1QmDXKZn7OYGjpVpkVZ0fXbV4
	 4Y9K15mkgfs/u+9onhkO8W/M0WsXsRd/XbKAE+OF6+b7lTW3UuZYBShTi7tw9Pk2ce024
	 xPddVbLCuDvwYKXnHnkuRfk38PV4O8X3IDNHRr6NhMtjmOLBeUGOJeADKI/rVM5ULIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XANRPksy;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 191B5606A31D
	for <keyrings@vger.kernel.org>; Mon,  7 Dec 2026 22:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 191B5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XANRPksy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796681496;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9R/s+sZlZH7IS4uCbIdxxqlITCeDDCtFBRB57O5XLjY=;
	b=XANRPksyPEVygnAEibBapeRGj14wLdJRCs1m9ARyNz9Oe2lun8zr/mfkfPRqCUH8M3FSRb
	dFT//6nedl15WbFxrTSXuRZBe734R3RRehKkYlAQ0/wfrCXJCMeff5HZTbHMtVL9kEdcr8
	w7RzCf26EYBEYpyjhdC1Qb/qLCR9kiE=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-553-Vnx325DENDqAe43l5XuRBQ-1; Mon,
 7 Dec 2026 22:11:30 +0000
X-MC-Unique: Vnx325DENDqAe43l5XuRBQ-1
X-Mimecast-MFC-AGG-ID: Vnx325DENDqAe43l5XuRBQ_1796681488
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8849B18089B4;
	Mon,  7 Dec 2026 22:11:28 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id C00A92F1;
	Mon,  7 Dec 2026 22:11:27 +0000 (UTC)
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
 boundary=3d3c47ade3493325acc1041ed8b64121d656f0a9ba8ea19309098012e1f0;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Mon, 07 Dec 2026 19:11:26 -0300
Message-Id: <DNEUFK8DOJLF.1QZOXSRXJGKR1@redhat.com>
Subject: Re: [RFC PATCH 8/8] ima: check the digest of every modsig signer
 against the blacklist
Cc: <linux-kernel@vger.kernel.org>, <keyrings@vger.kernel.org>,
 <roberto.sassu@huawei.com>, <dhowells@redhat.com>, <bauerman@linux.ibm.com>
From: "Bruno Meneguele" <bmeneg@redhat.com>
To: "Mimi Zohar" <zohar@linux.ibm.com>, <linux-integrity@vger.kernel.org>
References: <20261127025912.1383750-1-bmeneg@redhat.com>
 <20261127025912.1383750-9-bmeneg@redhat.com>
 <1cec199334d7e74cb8bfea78807a645c71275a20.camel@linux.ibm.com>
In-Reply-To: <1cec199334d7e74cb8bfea78807a645c71275a20.camel@linux.ibm.com>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

--3d3c47ade3493325acc1041ed8b64121d656f0a9ba8ea19309098012e1f0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8; format=Flowed

On Mon Dec 7, 2026 at 1:28 PM -03, Mimi Zohar wrote:
> On Thu, 2026-11-26 at 23:59 -0300, Bruno Meneguele wrote:
>> When checking the binary blacklist, traverse every signer content digest
>> appended to the file. If one digest fails (-EPERM), the content is deeme=
d
>> blocked.
>>
>> Signed-off-by: Bruno Meneguele <bmeneg@redhat.com>
>
> Thanks, Bruno.  It would be worthwhile to mention here in the patch descr=
iption
> that signatures based on pure ML-DSA without authenticated attributes are
> skipped, at least for now.
>
> Mimi

Sure. Will add it on v2.



--
Bruno Meneguele
PGP Key: http://bmeneg.com/pubkey.txt


--3d3c47ade3493325acc1041ed8b64121d656f0a9ba8ea19309098012e1f0
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQFGBAABCgAwFiEEdWo6nTbnZdbDmXutYdRkFR+RokMFAmsXLw4SHGJtZW5lZ0By
ZWRoYXQuY29tAAoJEGHUZBUfkaJDOBIIALmrp6O7BzMNsjtRsQyDvSh0aZhQYmwI
QOfGgfP62Pnq+I7WV3Y4PtDKZAOpUGx0I25IoGUR0T98x+/69WJeTp0GZDa0w3oC
q2HIw9CGARaPyglyCTX6jpagMWGTnVNdiQ3YrY+upRX04IYgZxkDja3Jgzykmg+d
qrFngJgFVdIPXrxx+Np4rscaZAVVvTA1ERQHYnl5yxY1xLzURImeB2quJDuPocX1
tM0Aabb30Wk9r+9cwYfF4jRTHsZjv5zJooCnqWqiBtLUJiY5QdxNyhKv4cAybY89
Lx2ZjAVAbu1/b57W1IZDMuUGCrGLd5n5/soLSqulVxlG603D9yEpN9E=
=uKTa
-----END PGP SIGNATURE-----

--3d3c47ade3493325acc1041ed8b64121d656f0a9ba8ea19309098012e1f0--

