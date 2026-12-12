import uuid

from flask import Blueprint, request, jsonify

from . import db

bp = Blueprint('drop', __name__, url_prefix='/drop')


@bp.route('/dropme', methods=['POST'])
def add_drop():
    payload = request.get_json(silent=True)
    if not isinstance(payload, dict) or 'data' not in payload:
        return jsonify(success=False, error="JSON body with a 'data' field is required."), 400

    path = uuid.uuid4().hex
    conn = db.get_db()
    conn.execute('insert into drop_table (path, data) values (?, ?)', (path, payload['data'],))
    conn.commit()

    return jsonify(success=True, path=path)


@bp.route('/retrieve/<path_id>', methods=['GET'])
def retrieve(path_id):
    conn = db.get_db()
    record = conn.execute('select data from drop_table where path = ?', (path_id,)).fetchone()
    if record is None:
        return jsonify(success=False, error='Not found.'), 404

    return jsonify(success=True, data=record['data'])
